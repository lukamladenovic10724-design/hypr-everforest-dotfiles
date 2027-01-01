#!/usr/bin/env bash
WALL="$HOME/Pictures/Pozadine/1.png"
[ -f "$WALL" ] || exit 0
pgrep -x awww-daemon >/dev/null 2>&1 || { awww-daemon >/tmp/awww.log 2>&1 & disown; }
for i in $(seq 1 20); do awww query >/dev/null 2>&1 && break; sleep 0.25; done
awww img "$WALL" --transition-type grow --transition-fps 180
