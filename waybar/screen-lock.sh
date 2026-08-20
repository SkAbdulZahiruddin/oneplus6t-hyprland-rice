#!/bin/bash

# Screen Lock Wrapper for Hyprlock & wvkbd

SESSION_TYPE=$XDG_SESSION_TYPE

case "$SESSION_TYPE" in
    "wayland")
        if [[ "$1" == "--suspend" ]]; then
            systemctl suspend
        fi
        if ! pgrep -x wvkbd-deskintl >/dev/null; then
            wvkbd-deskintl -H 350 --hidden &
            sleep 0.3
        fi
        (sleep 0.4 && pkill -SIGUSR2 wvkbd-deskintl) &
        hyprlock
        pkill -SIGUSR2 wvkbd-deskintl 2>/dev/null
        ;;
    "x11")
        if [[ "$1" == "--suspend" ]]; then
            systemctl suspend
        fi
        betterlockscreen -l dim
        ;;
    *)
        echo "The session type is not defined or is not Wayland/X11."
esac
