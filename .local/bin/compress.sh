#!/bin/sh
# compress - shrink video and audio files with ffmpeg

set -u

crf=28
abr=128k
preset=fast
force=0

usage() {
    cat <<EOF
Usage: compress [options] <file>...

Options:
  -c <crf>      video quality, 0-51, lower is better (default: $crf)
  -p <preset>   x264 preset, e.g. fast, medium, slow (default: $preset)
  -b <bitrate>  audio bitrate (default: $abr)
  -f            overwrite existing output
  -h            show this help

Output: video -> <name>_compressed.mp4, audio -> <name>_compressed.mp3
EOF
}

err() {
    printf 'Error: %s\n' "$*" >&2
}

while getopts c:p:b:fh opt; do
    case $opt in
        c) crf=$OPTARG ;;
        p) preset=$OPTARG ;;
        b) abr=$OPTARG ;;
        f) force=1 ;;
        h) usage; exit 0 ;;
        *) usage >&2; exit 1 ;;
    esac
done
shift $((OPTIND - 1))

if [ "$#" -eq 0 ]; then
    usage >&2
    exit 1
fi

for cmd in ffmpeg ffprobe; do
    command -v "$cmd" >/dev/null 2>&1 || { err "$cmd is required"; exit 1; }
done

# Temporary directory of the job in progress, removed on exit or interrupt
tmpdir=
cleanup() {
    [ -n "$tmpdir" ] && rm -rf -- "$tmpdir"
    tmpdir=
}
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

# has_stream <specifier> <file>
has_stream() {
    [ -n "$(ffprobe -v error -select_streams "$1" \
        -show_entries stream=index -of csv=p=0 "file:$2")" ]
}

size_of() {
    wc -c < "$1" | tr -d ' '
}

compress_one() {
    input=$1

    [ -f "$input" ] || { err "File not found: $input"; return 1; }

    # Split into directory and name, so dots in directories don't matter
    case $input in
        */*) dir=${input%/*} name=${input##*/} ;;
        *)   dir=. name=$input ;;
    esac
    case $name in
        ?*.*) stem=${name%.*} ;;
        *)    stem=$name ;;
    esac

    case $name in
        *.[jJ][pP][gG]|*.[jJ][pP][eE][gG]|*.[pP][nN][gG]|*.[wW][eE][bB][pP]|*.[gG][iI][fF])
            err "Images are not supported: $input"
            return 1 ;;
    esac

    # "V" is real video only; it ignores cover art embedded in audio files
    if has_stream V:0 "$input"; then
        kind=video ext=mp4
    elif has_stream a:0 "$input"; then
        kind=audio ext=mp3
    else
        err "No audio or video stream found: $input"
        return 1
    fi

    output=$dir/${stem}_compressed.$ext

    if [ -e "$output" ] && [ "$force" -eq 0 ]; then
        err "Output already exists (use -f): $output"
        return 1
    fi

    # Encode into a temp directory so a failed run leaves no partial output
    tmpdir=$(mktemp -d "$dir/.compress.XXXXXX") || return 1
    tmp=$tmpdir/out.$ext

    printf 'Compressing %s: %s\n' "$kind" "$input"

    if [ "$kind" = video ]; then
        ffmpeg -nostdin -hide_banner -loglevel error -stats \
            -i "file:$input" \
            -map 0:V:0 -map '0:a?' \
            -c:v libx264 -crf "$crf" -preset "$preset" \
            -vf 'scale=trunc(iw/2)*2:trunc(ih/2)*2' -pix_fmt yuv420p \
            -c:a aac -b:a "$abr" \
            -movflags +faststart \
            "file:$tmp"
    else
        ffmpeg -nostdin -hide_banner -loglevel error -stats \
            -i "file:$input" \
            -map 0:a:0 \
            -c:a libmp3lame -b:a "$abr" \
            "file:$tmp"
    fi || { err "Compression failed: $input"; cleanup; return 1; }

    old=$(size_of "$input")
    new=$(size_of "$tmp")

    if [ "$new" -ge "$old" ]; then
        printf 'Skipped: result would not be smaller: %s\n' "$input"
        cleanup
        return 0
    fi

    mv -f -- "$tmp" "$output" || { cleanup; return 1; }
    cleanup

    awk -v o="$old" -v n="$new" -v f="$output" 'BEGIN {
        printf "Done: %s (%.1f MB -> %.1f MB, %.0f%% smaller)\n",
            f, o / 1048576, n / 1048576, (o - n) * 100 / o
    }'
}

status=0
for file in "$@"; do
    compress_one "$file" || status=1
done
exit "$status"
