#!/bin/sh
# Pick a mango animation style with fuzzel; writes the choice to ani.conf.

dir="/home/void/.config/mango"

choice=$(printf 'fast\nslow\nno\n' | \
	fuzzel -p 'animations: ' -w 30% -I -l 3 --no-mouse --dmenu \
	--match-mode=exact --no-sort)

# Escape or unknown input: do nothing
case "$choice" in
	fast|slow|no) ;;
	*) exit 0 ;;
esac

if [ ! -f "$dir/ani_$choice.conf" ]; then
	notify-send "mango animations" "Missing ani_$choice.conf" 2>/dev/null
	echo "Missing $dir/ani_$choice.conf" >&2
	exit 1
fi

printf 'source=./ani_%s.conf\n' "$choice" > "$dir/ani.conf" || exit 1

if mmsg dispatch reload_config >/dev/null 2>&1 || mmsg -d reload_config >/dev/null 2>&1; then
	notify-send "mango animations" "Switched to $choice" 2>/dev/null
else
	notify-send "mango animations" "Set to $choice. Reload mango manually." 2>/dev/null
fi
exit 0
