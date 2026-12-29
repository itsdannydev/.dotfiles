#!/usr/bin/env bash
##========================================================================##
##                                                                        ##
##                      !!!  KEEP IN SYNC  !!!                            ##
##                                                                        ##
##  This file and   config/hypr/conf/autostart.lua   start the same things.##
##                                                                        ##
##    init.sh        ->  once, at the end of install.sh                   ##
##    autostart.lua  ->  every time Hyprland starts                       ##
##                                                                        ##
##  Changed something here? Compare it with autostart.lua and update that ##
##  file as well.                                                         ##
##                                                                        ##
##========================================================================##


start() {
    local name
    name="$(basename "$1")"
    if ! command -v "$1" >/dev/null; then
        echo "$name not installed"
    elif pgrep -x "$name" >/dev/null; then
        echo "$name already running"
    else
        nohup "$1" >/dev/null 2>&1 &
        echo "$name started"
    fi
}

# creates the color files, so it goes first
if [ -e ~/.config/hypr/scripts/themectl ]; then
    ~/.config/hypr/scripts/themectl init
else
    echo "themectl not found, is the hypr config installed?"
fi

start /usr/lib/hyprpolkitagent/hyprpolkitagent
start mako
start hyprpaper

pkill -x waybar   # restart it, so it loads the new colors
sleep 0.5
start waybar

# flag file: install.sh skips this script from now on (delete it to run again)
touch "$(dirname "${BASH_SOURCE[0]}")/.initialized"
