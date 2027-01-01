#!/usr/bin/env bash
awww-daemon >/tmp/awww.log 2>&1 &
i=0; while [ ! -S /run/user/1000/wayland-1-awww-daemon.sock ] && [ $i -lt 30 ]; do sleep 0.2; i=$((i+1)); done
~/.config/hypr/wallpaper.sh >/tmp/wallpaper.log 2>&1
waybar >/tmp/waybar.log 2>&1 &
