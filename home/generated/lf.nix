# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."lf/lfrc".text = ''
    set hidden true
    set ignorecase true
    set icons true
    set scrolloff 10
    set autoquit true
    set shellopts '-eu'
    set ifs "\n"
    set previewer '~/.config/lf/scope'
    cmd on-select &{{
        lf -remote "send $id redraw"
    }}

    cmd mkdir $mkdir -p "$@"
    cmd mkfile $touch "$@" && $EDITOR "$@"

    cmd open &{{
    	case $(file --mime-type -Lb $f) in
    		text/*|application/json|application/javascript|inode/*|application/*-ini) lf -remote "send $id \$nvim \$fx";;
    		image/xml) display -- $f ;;
    		image/svg|image/*) imv "$f";;
    		image/vnd.djvu|application/pdf|application/postscript) zathura $fx >/dev/null 2>&1 ;;
    		text/*|application/json|inode/x-empty|application/x-subrip) $EDITOR $fx;;
    		image/x-xcf) setsid -f gimp $f >/dev/null 2>&1 ;;
    		audio/*|video/*|application/ogg) mpv --force-window "$f";;
    		application/pgp-encrypted) $EDITOR $fx ;;
    		application/pdf|image/vnd.djvu|application/x-cbr|application/x-cbz|application/x-comic|application/x-comic+zip) zathura "$f";;
    		application/vnd.oasis.opendocument.*|application/vnd.ms-office|application/vnd.openxmlformats-officedocument.*|application/vnd.sun.xml.*) libreoffice "$f";;
    		*) xdg-open "$f"
    	esac
    }}
    cmd extract ''${{
    	clear; tput cup $(($(tput lines)/3)); tput bold
    	set -f
    	printf "%s\n\t" "$fx"
    	printf "extract? [y/N] "
    	read ans
    	[ $ans = "y" ] && {
    		case $fx in
    			*.tar.bz2)	tar xjf $fx	;;
    			*.tar.gz)	tar xzf $fx	;;
    			*.bz2)		bunzip2 $fx	;;
    			*.rar)		unrar e $fx	;;
    			*.gz)		gunzip $fx	;;
    			*.tar)		tar xf $fx	;;
    			*.tbz2)		tar xjf $fx	;;
    			*.tgz)		tar xzf $fx	;;
    			*.zip)		unzip $fx	;;
    			*.Z)		uncompress $fx	;;
    			*.7z)		7z x $fx	;;
    			*.tar.xz)	tar xf $fx	;;
    		esac
    	}
    }}
    cmd delete ''${{
    	clear; tput cup $(($(tput lines)/3)); tput bold
    	set -f
    	printf "%s\n\t" "$fx"
    	printf "delete?[y/N] "
    	read ans
    	[ $ans = "y" ] && rm -rf -- $fx
    }}
    cmd moveto ''${{
    	set -f
    	clear; tput cup $(($(tput lines)/3))
    	dest=$(sed -e 's/\s*#.*//' -e '/^$/d' "''${XDG_CONFIG_HOME:-$HOME/.config}/shell/bm-dirs" | while read -r line; do eval echo "$line"; done | fzf --layout=reverse --height 40% --prompt 'Move to where? ')
    	[ -z "$dest" ] && exit
    	destpath=$(eval printf '%s' \"$dest\")
    	clear; tput cup $(($(tput lines)/3)); tput bold
    	echo "From:"
    	echo "$fx" | sed 's/^/   /'
    	printf "To:\n   %s\n\n\tmove?[y/N]" "$destpath"
    	read -r ans
    	[ "$ans" != "y" ] && exit
    	for x in $fx; do
    		mv -iv "$x" "$destpath"
    	done &&
    	notify-send "File(s) moved." "File(s) moved to $destpath."
    }}
    cmd copyto ''${{
    	set -f
    	clear; tput cup $(($(tput lines)/3))
    	dest=$(sed -e 's/\s*#.*//' -e '/^$/d' "''${XDG_CONFIG_HOME:-$HOME/.config}/shell/bm-dirs" | while read -r line; do eval echo "$line"; done | fzf --layout=reverse --height 40% --prompt 'Copy to where? ')
    	[ -z "$dest" ] && exit
    	destpath=$(eval printf '%s' \"$dest\")
    	clear; tput cup $(($(tput lines)/3)); tput bold
    	echo "From:"
    	echo "$fx" | sed 's/^/   /'
    	printf "To:\n   %s\n\n\tcopy?[y/N]" "$destpath"
    	read -r ans
    	[ "$ans" != "y" ] && exit
    	for x in $fx; do
    		cp -ivr "$x" "$destpath"
    	done &&
    	notify-send "File(s) copied." "File(s) copied to $destpath."
    }}
    cmd bulkrename ''${{
    	tmpfile_old="$(mktemp)"
    	tmpfile_new="$(mktemp)"
    	[ -n "$fs" ] && fs=$(basename -a $fs) || fs=$(ls)
    	echo "$fs" > "$tmpfile_old"
    	echo "$fs" > "$tmpfile_new"
    	$EDITOR "$tmpfile_new"
    	[ "$(wc -l < "$tmpfile_old")" -eq "$(wc -l < "$tmpfile_new")" ] || { rm -f "$tmpfile_old" "$tmpfile_new"; exit 1; }
    	paste "$tmpfile_old" "$tmpfile_new" | while IFS="$(printf '\t')" read -r src dst
    	do
    		[ "$src" = "$dst" ] || [ -e "$dst" ] || mv -- "$src" "$dst"
    	done
    	rm -f "$tmpfile_old" "$tmpfile_new"
    	lf -remote "send $id unselect"
    }}

    # Bindings
    map c
    map d
    map m

    map dd delete
    map du %du -sh "$f"
    map bak %bak "$f"
    map p paste
    map x cut
    # map x $$f
    map X !$f
    map y copy
    map <enter> open
    map o $mpv --force-window "$f"
    map me $chmod +x "$f"
    map <esc> clear

    map C copyto
    map M moveto
    map R bulkrename
    map zi extract
    map <c-n> push :mkdir<space>""<left>

    map . set hidden!
    map <c-r> reload
    map <c-s> set hidden!

    map mf push :mkfile<space>""<left>
    map md push :mkdir<space>""<left>

    map a $printf '#!/bin/sh\npkill swaybg\nnohup swaybg -i "%s" >/dev/null 2>&1 &\n' "$f" > "$HOME/.local/bin/setbgw" && chmod +x "$HOME/.local/bin/setbgw" && "$HOME/.local/bin/setbgw"

    map W $setsid -f $TERMINAL >/dev/null 2>&1
    map U $printf "%s" "$fx" | xclip -selection clipboard
    map u $printf "%s" "$fx" | sed 's/.*\///' | xclip -selection clipboard
    map T $nsxiv -t "$(pwd)"
    map <c-l> unselect
    map <c-f> $lf -remote "send $id select \"$(fzf)\""
    map V push :!nvim<space>

    map gc cd ~/.config
    map gb cd ~/.local/bin
    map gn cd ~/.local/dox/notes
    map gk cd ~/.local/dox/books
    map gd cd ~/.local/dev
    map gi cd ~/.local/img
    map gm cd ~/.local/music
    map ga cd ~/.local/audio
    map gv cd ~/.local/vids
    map gs cd ~/.local/share
    map gr cd ~/.local/git-repos
    map gw cd ~/.local/share/void-wall
    map gp cd ~/.local/practice
    map gl cd ~/.local/dl
    map gx cd ~/.local/dox
    map gt cd /opt/void/
    map H cd ~
    map gg top
  '';
  xdg.configFile."lf/icons".text = ''
    di	📁
    fi	📃
    tw	🤝
    ow	📂
    ln	⛓
    or	❌
    ex	🎯
    *.txt	ww
    *.mom	ww
    *.me	ww
    *.ms	ww
    *.avif	🖼
    *.png	🖼
    *.webp	🖼
    *.ico	🖼
    *.jpg	📸
    *.jpe	📸
    *.jpeg	📸
    *.gif	🖼
    *.svg	🗺
    *.tif	🖼
    *.tiff	🖼
    *.xcf	🖌
    *.html	🌎
    *.xml	📰
    *.gpg	🔒
    *.css	🎨
    *.pdf	📚
    *.djvu	📚
    *.epub	📚
    *.csv	📓
    *.xlsx	📓
    *.tex	📜
    *.md	📘
    *.r	📊
    *.R	📊
    *.rmd	📊
    *.Rmd	📊
    *.m	📊
    *.mp3	🎵
    *.opus	🎵
    *.ogg	🎵
    *.m4a	🎵
    *.flac	🎼
    *.wav	🎼
    *.mkv	🎥
    *.mp4	🎥
    *.webm	🎥
    *.mpeg	🎥
    *.avi	🎥
    *.mov	🎥
    *.mpg	🎥
    *.wmv	🎥
    *.m4b	🎥
    *.flv	🎥
    *.zip	📦
    *.rar	📦
    *.7z	📦
    *.tar	📦
    *.z64	🎮
    *.v64	🎮
    *.n64	🎮
    *.gba	🎮
    *.nes	🎮
    *.gdi	🎮
    *.1	ℹ
    *.nfo	ℹ
    *.info	ℹ
    *.log	📙
    *.iso	📀
    *.img   📀
    *.bib   🎓
    *.ged   👪
    *.part  💔
    *.torrent 🔽
    *.jar   ♨
    *.java	♨
  '';
  xdg.configFile."lf/scope".text = ''
    #!/bin/sh
    # sudo pacman -S file bat chafa ffmpegthumbnailer mediainfo lesspipe inkscape atool

    image() {
        chafa -f sixels -s "$2x$3" --animate off --polite on "$1"
    }

    CACHE_DIR="$HOME/.cache/lf"
    mkdir -p "$CACHE_DIR"
    CACHE="$CACHE_DIR/thumb.$(stat --printf '%n\0%i\0%F\0%s\0%W\0%Y' -- "$(readlink -f "$1")" | sha256sum | awk '{print $1}')"

    case "$(file --dereference --brief --mime-type -- "$1")" in
        image/svg+xml)
            [ ! -f "$CACHE.png" ] && inkscape --convert-dpi-method=none -o "$CACHE.png" \
                --export-overwrite -D "$1" > /dev/null 2>&1
            image "$CACHE.png" "$2" "$3" ;;
        image/*)
            image "$1" "$2" "$3" ;;
        video/*)
            [ ! -f "$CACHE.jpg" ] && ffmpegthumbnailer -i "$1" -o "$CACHE.jpg" -s 0
            image "$CACHE.jpg" "$2" "$3" ;;
        application/pdf|*/pdf)
            [ ! -f "$CACHE.jpg" ] && pdftoppm -jpeg -f 1 -singlefile "$1" "$CACHE"
            image "''${CACHE}.jpg" "$2" "$3" ;;
        audio/*)
            mediainfo "$1" ;;
        text/html)
            lynx -width="$2" -display_charset=utf-8 -dump "$1" ;;
        text/troff)
            man ./ "$1" | col -b ;;
        text/*|application/json|application/javascript|*/xml)
            cat "$1" ;;
        application/*zip|application/x-tar|application/x-bzip2|application/x-xz)
            atool --list -- "$1" ;;
        *opendocument*)
            odt2txt "$1" ;;
        *)
            lesspipe "$1" || cat "$1" ;;
    esac
    exit 1
  '';
  xdg.configFile."lf/scope".executable = true;
}
