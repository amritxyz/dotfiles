#!/bin/sh
#
# pass-setup.sh - set up GPG + pass from scratch.
#
#   * configures gpg-agent with pinentry-fuzzel
#   * creates a new GPG key OR imports an existing private key OR reuses a key
#   * runs `pass init <fingerprint>`
#   * collects passwords via a temporary file (in RAM when possible), stores each
#     in `pass`, then securely wipes every temporary file
#   * `--change-passphrase` changes your private key's passphrase
#
# This script itself contains no secrets and is safe to keep in your dotfiles.

set -eu
umask 077

##
# Config
##
export GNUPGHOME="${GNUPGHOME:-$HOME/.config/gnupg}"
STORE_DIR="${PASSWORD_STORE_DIR:-$HOME/.password-store}"
OVERWRITE=0
CHANGE_PASS=0
WORK_DIR=""

usage() {
	cat <<EOF
Usage: ${0##*/} [options]

Options:
  --overwrite      Overwrite existing pass entries (default: skip them).
  --change-passphrase
                   Only change the passphrase of a private key, then exit.
  -h, --help       Show this help.

Password entry format (one per line, '#' lines are comments):
  email my_email_password
  github my_github_password
  codeberg my_codeberg_password
The first word is the entry name, the rest of the line is the password.

GNUPGHOME in use: $GNUPGHOME
EOF
}

while [ "$#" -gt 0 ]; do
	case "$1" in
		--overwrite) OVERWRITE=1; shift ;;
		--change-passphrase) CHANGE_PASS=1; shift ;;
		-h | --help) usage; exit 0 ;;
		*) printf 'Unknown option: %s\n' "$1" >&2; usage; exit 1 ;;
	esac
done

##
# Helpers
##
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
info() { printf '\n==> %s\n' "$*"; }
ask_yn() {
	printf '%s [y/N] ' "$1"
	read -r _ay_a || true
	case "${_ay_a:-}" in
		[Yy]*) return 0 ;;
		*) return 1 ;;
	esac
}
expand_tilde() {
	case "$1" in
		"~") printf '%s\n' "$HOME" ;;
		"~/"*) printf '%s/%s\n' "$HOME" "${1#"~/"}" ;;
		*) printf '%s\n' "$1" ;;
	esac
}

# Overwrite then unlink a file.
secure_rm() {
	for _srm_f in "$@"; do
		[ -f "$_srm_f" ] || continue
		if command -v shred >/dev/null 2>&1; then
			shred -u -n 3 -z -- "$_srm_f" 2>/dev/null || rm -f -- "$_srm_f"
		else
			_srm_size=$(wc -c <"$_srm_f" 2>/dev/null || echo 0)
			if [ "$_srm_size" -gt 0 ]; then
				dd if=/dev/urandom of="$_srm_f" bs="$_srm_size" count=1 conv=notrunc >/dev/null 2>&1 || true
			fi
			rm -f -- "$_srm_f"
		fi
	done
}

# Wipe every file in the private work dir (incl. editor swap/backup files).
wipe_workdir() {
	[ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ] || return 0
	find "$WORK_DIR" -type f 2>/dev/null | while IFS= read -r _ww_f; do
	secure_rm "$_ww_f"
done
rm -rf -- "$WORK_DIR"
WORK_DIR=""
}

cleanup() {
	set +e
	wipe_workdir
}
trap cleanup EXIT
trap 'echo; echo "Interrupted."; exit 130' INT TERM HUP

make_workdir() {
	for _mw_base in /dev/shm "${XDG_RUNTIME_DIR:-}" "${TMPDIR:-/tmp}"; do
		if [ -n "$_mw_base" ] && [ -d "$_mw_base" ] && [ -w "$_mw_base" ]; then
			WORK_DIR="$(mktemp -d "$_mw_base/pass-setup.XXXXXX")"
			case "$_mw_base" in
				/dev/shm | /run/user/*) ;;
				*) printf 'Warning: temp dir is not RAM-backed (%s); files will be shredded, but this is weaker on SSD/CoW filesystems.\n' "$_mw_base" >&2 ;;
			esac
			return 0
		fi
	done
	die "could not create a temporary directory"
}

# Print primary-key fingerprints of all secret keys, one per line.
list_fprs() {
	gpg --batch --with-colons --list-secret-keys 2>/dev/null |
		awk -F: '$1=="sec"{s=1;next} s&&$1=="fpr"{print $10;s=0}' || true
}

# Does this key have a usable (non-expired/revoked) encryption-capable key?
can_encrypt() {
	gpg --batch --with-colons --list-keys "$1" 2>/dev/null |
		awk -F: '($1=="pub"||$1=="sub") && $2!="e" && $2!="r" && $2!="i" && $2!="d" && $12 ~ /[eE]/ {f=1} END{exit !f}'
}

##
# Steps
##
check_deps() {
	_cd_missing=""
	command -v gpg >/dev/null 2>&1 || _cd_missing="$_cd_missing gnupg"
	command -v gpgconf >/dev/null 2>&1 || _cd_missing="$_cd_missing gnupg"
	command -v pass >/dev/null 2>&1 || _cd_missing="$_cd_missing pass"
	PINENTRY="$(command -v pinentry-fuzzel || true)"
	[ -n "$PINENTRY" ] || _cd_missing="$_cd_missing pinentry-fuzzel"
	if [ -n "$_cd_missing" ]; then
		printf 'Missing: %s\n' "$(printf '%s\n' $_cd_missing | sort -u | tr '\n' ' ')" >&2
		echo "Install e.g.:  Debian/Ubuntu: sudo apt install gnupg pass pinentry-curses" >&2
		echo "               Arch:          sudo pacman -S gnupg pass pinentry" >&2
		echo "               Fedora:        sudo dnf install gnupg2 pass pinentry" >&2
		exit 1
	fi
}

setup_agent() {
	info "Configuring gpg-agent (GNUPGHOME=$GNUPGHOME)"
	mkdir -p "$GNUPGHOME"
	chmod 700 "$GNUPGHOME"

	_sa_conf="$GNUPGHOME/gpg-agent.conf"
	if [ -L "$_sa_conf" ]; then echo "gpg-agent.conf is managed by Home Manager; nothing to write."; return 0 2>/dev/null || exit 0; fi
	_sa_new="pinentry-program $PINENTRY
	enable-ssh-support

	max-cache-ttl 3600
	default-cache-ttl 3600
	max-cache-ttl-ssh 3600
	default-cache-ttl-ssh 3600
	"
	if [ -f "$_sa_conf" ] && ! printf '%s' "$_sa_new" | cmp -s - "$_sa_conf"; then
		cp -p "$_sa_conf" "$_sa_conf.bak.$(date +%s)"
		echo "Existing gpg-agent.conf backed up."
	fi
	printf '%s' "$_sa_new" >"$_sa_conf"
	chmod 600 "$_sa_conf"

	if tty -s; then
		GPG_TTY="$(tty)"
		export GPG_TTY
	fi

	gpgconf --kill gpg-agent || true
	gpgconf --launch gpg-agent
	gpg-connect-agent updatestartuptty /bye >/dev/null 2>&1 || true
}

diff_fprs() {
	{
		printf '%s\n' "$1" | sed 's/^/B:/'
		printf '%s\n' "$2" | sed 's/^/A:/'
	} | awk '/^A:/ { k = substr($0, 3); if (k != "" && !seen[k]) print k } /^B:/ { seen[substr($0, 3)] = 1 }'
}

create_key() {
	printf 'Real name: '
	read -r _ck_name
	printf 'Email: '
	read -r _ck_email
	printf 'Expiry (e.g. 2y, 0 = never) [2y]: '
	read -r _ck_expiry
	_ck_expiry="${_ck_expiry:-2y}"
	[ -n "$_ck_name" ] && [ -n "$_ck_email" ] || die "name and email are required"
	_ck_uid="$_ck_name <$_ck_email>"

	_ck_before="$(list_fprs)"
	info "Generating key (you will be asked for a passphrase via pinentry)"
	gpg --quick-generate-key "$_ck_uid" default default "$_ck_expiry"
	_ck_after="$(list_fprs)"
	NEW_FPRS="$(diff_fprs "$_ck_before" "$_ck_after")"
}

import_key() {
	printf 'Path to private key file: '
	read -r _ik_path
	_ik_path="$(expand_tilde "$_ik_path")"
	[ -f "$_ik_path" ] || die "private key not found: $_ik_path"

	_ik_before="$(list_fprs)"
	info "Importing key (you may be asked for its passphrase)"
	gpg --import "$_ik_path"
	_ik_after="$(list_fprs)"
	NEW_FPRS="$(diff_fprs "$_ik_before" "$_ik_after")"

	if ask_yn "Securely delete the key file '$_ik_path' now?"; then
		secure_rm "$_ik_path"
		echo "Deleted."
	fi
}

select_key() {
	_sk_fprs="$(list_fprs)"
	[ -n "$_sk_fprs" ] || die "no secret keys found in $GNUPGHOME"
	_sk_count="$(printf '%s\n' "$_sk_fprs" | wc -l)"

	if [ "$_sk_count" -eq 1 ]; then
		KEY_FPR="$_sk_fprs"
		return
	fi

	echo
	_sk_i=0
	for _sk_fpr in $_sk_fprs; do
		_sk_i=$((_sk_i + 1))
		printf '[%d]\n' "$_sk_i"
		gpg --list-secret-keys --keyid-format LONG "$_sk_fpr" | sed 's/^/    /'
	done
	printf 'Select key number: '
	read -r _sk_choice
	case "$_sk_choice" in
		'' | *[!0-9]*) die "invalid selection" ;;
	esac
	[ "$_sk_choice" -ge 1 ] && [ "$_sk_choice" -le "$_sk_count" ] || die "invalid selection"
	KEY_FPR="$(printf '%s\n' "$_sk_fprs" | sed -n "${_sk_choice}p")"
}

choose_key() {
	echo "How do you want to get your GPG key?"
	echo "  1) Create a new key"
	echo "  2) Import an existing private key file"
	echo "  3) Use a key already in my keyring"
	printf 'Choice [1-3]: '
	read -r _chk_c
	NEW_FPRS=""
	case "$_chk_c" in
		1) create_key ;;
		2) import_key ;;
		3) ;;
		*) die "invalid choice" ;;
	esac

	# Auto-detect: if exactly one new key appeared, use it; otherwise pick.
	if [ -n "$NEW_FPRS" ] && [ "$(printf '%s\n' "$NEW_FPRS" | wc -l)" -eq 1 ]; then
		KEY_FPR="$NEW_FPRS"
	else
		select_key
	fi

	can_encrypt "$KEY_FPR" || die "key $KEY_FPR has no usable encryption subkey (expired/revoked/sign-only?)"

	# Imported keys are not trusted by default; pass/gpg would then refuse or prompt.
	printf '%s:6:\n' "$KEY_FPR" | gpg --batch --import-ownertrust >/dev/null 2>&1

	info "Using key"
	gpg --list-secret-keys --keyid-format LONG "$KEY_FPR"
}

backup_key() {
	ask_yn "Export a passphrase-protected backup of the private key (to store OFFLINE)?" || return 0
	_bk_short="$(printf '%s' "$KEY_FPR" | awk '{ print (length($0) > 16 ? substr($0, length($0) - 15) : $0) }')"
	printf 'Backup path [%s/gpg-backup-%s.asc]: ' "$HOME" "$_bk_short"
	read -r _bk_out
	_bk_out="${_bk_out:-$HOME/gpg-backup-$_bk_short.asc}"
	_bk_out="$(expand_tilde "$_bk_out")"
	[ ! -e "$_bk_out" ] || die "refusing to overwrite $_bk_out"
	gpg --export-secret-keys --armor "$KEY_FPR" >"$_bk_out"
	chmod 600 "$_bk_out"
	printf 'Written to %s (still protected by your key passphrase).\n' "$_bk_out"
	echo "Move it to offline storage and do NOT put it in your dotfiles."
	BACKUP_FILE="$_bk_out"
}

init_pass() {
	info "Initializing password store ($STORE_DIR)"
	if [ -f "$STORE_DIR/.gpg-id" ]; then
		_ip_cur="$(cat "$STORE_DIR/.gpg-id")"
		if [ "$_ip_cur" = "$KEY_FPR" ]; then
			echo "Store already initialized with this key."
			return
		fi
		printf 'Store already uses a different key: %s\n' "$_ip_cur"
		ask_yn "Re-encrypt the store to $KEY_FPR? (needs the old key to decrypt)" || die "aborted"
	fi
	pass init "$KEY_FPR"
}

collect_and_store() {
	info "Collecting passwords"
	make_workdir
	_cs_file="$WORK_DIR/passwords.txt"
	cat >"$_cs_file" <<'EOF'
# One entry per line:  <name> <password>
# Lines starting with '#' and blank lines are ignored.
# Names may include folders, e.g.  web/github
#
# email my_email_password
# github my_github_password
# codeberg my_codeberg_password

EOF

_cs_ed="${VISUAL:-${EDITOR:-}}"
if [ -z "$_cs_ed" ]; then
	for _cs_ed in nano vim vi; do command -v "$_cs_ed" >/dev/null 2>&1 && break || _cs_ed=""; done
fi
[ -n "$_cs_ed" ] || die "no editor found; set \$EDITOR"
# Intentional word splitting to support editors with flags (e.g. "code --wait")
# shellcheck disable=SC2086
set -- $_cs_ed
_cs_base="${1##*/}"

printf 'Opening %s - enter passwords, save and quit.\n' "$1"
case "$_cs_base" in
	vi | vim | nvim) "$@" -n -i NONE -c 'set nobackup nowritebackup noundofile viminfo=' "$_cs_file" ;;
	*) "$@" "$_cs_file" ;;
esac

_cs_cr="$(printf '\r')"
_cs_stored=0
_cs_skipped=0
while IFS= read -r _cs_line <&3 || [ -n "$_cs_line" ]; do
	_cs_line="${_cs_line%$_cs_cr}"
	_cs_line="${_cs_line#"${_cs_line%%[![:space:]]*}"}"
	case "$_cs_line" in
		"" | \#*) continue ;;
	esac

		_cs_name="${_cs_line%%[[:space:]]*}"
		_cs_pw="${_cs_line#"$_cs_name"}"
		_cs_pw="${_cs_pw#"${_cs_pw%%[![:space:]]*}"}"

		if [ -z "$_cs_pw" ]; then
			printf "  !! skipping '%s': no password given\n" "$_cs_name"
			_cs_skipped=$((_cs_skipped + 1))
			continue
		fi
		case "$_cs_name" in
			/* | *..*)
				printf "  !! skipping '%s': invalid entry name\n" "$_cs_name"
				_cs_skipped=$((_cs_skipped + 1))
				continue
				;;
		esac
		if [ -e "$STORE_DIR/$_cs_name.gpg" ] && [ "$OVERWRITE" -eq 0 ]; then
			printf "  -- '%s' already exists (use --overwrite to replace)\n" "$_cs_name"
			_cs_skipped=$((_cs_skipped + 1))
			continue
		fi

		printf '%s\n' "$_cs_pw" | pass insert -m -f "$_cs_name" >/dev/null
		printf '  -> %s\n' "$_cs_name"
		_cs_stored=$((_cs_stored + 1))
	done 3<"$_cs_file"
	unset _cs_pw _cs_line

	# Wipe immediately; don't wait for exit.
	wipe_workdir
	printf 'Stored: %d   Skipped: %d   (temporary files securely wiped)\n' "$_cs_stored" "$_cs_skipped"
}

change_passphrase() {
	command -v gpg >/dev/null 2>&1 || die "gpg not found"
	if tty -s; then GPG_TTY="$(tty)"; export GPG_TTY; fi
	select_key
	info "Changing passphrase for $KEY_FPR (old passphrase first, then the new one twice)"
	gpg --change-passphrase "$KEY_FPR"
	gpgconf --kill gpg-agent || true
	echo "Done. Your pass store does NOT need re-encrypting."
	echo "Old key backups still use the OLD passphrase - re-export them."
}

##
# Main
##
[ -t 0 ] && [ -t 1 ] || die "run this script from an interactive terminal"

BACKUP_FILE=""
KEY_FPR=""
NEW_FPRS=""

if [ "$CHANGE_PASS" -ne 0 ]; then
	change_passphrase
	exit 0
fi

check_deps
setup_agent
choose_key
backup_key
init_pass
collect_and_store

info "Password store"
pass

cat <<EOF

Done.

Add these to your shell rc (they're not secret, fine for dotfiles):
  export GNUPGHOME="$GNUPGHOME"
  export GPG_TTY=\$(tty)
  export SSH_AUTH_SOCK="\$(gpgconf --list-dirs agent-ssh-socket)"   # gpg-agent SSH support

Use it:  pass show email   |   pass -c github   |   pass insert name
EOF
