#!/usr/bin/env bash
# Restart Waybar using the V2 script-local config and stylesheet.
killall -q waybar
while pgrep -x waybar > /dev/null; do
    sleep 0.1
done
waybar -c ~/.config/waybar/scripts/config.jsonc -s ~/.config/waybar/scripts/style.css &
