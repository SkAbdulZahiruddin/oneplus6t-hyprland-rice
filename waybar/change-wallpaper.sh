#!/usr/bin/env bash

# Wallpaper Switcher Script using awww

WALLPAPER_DIR="/home/Sakura/Pictures"

notify() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -i "preferences-desktop-wallpaper" "$1" "$2" 2>/dev/null
    fi
}

# Ensure Pictures folder exists
if [[ ! -d "$WALLPAPER_DIR" ]]; then
    mkdir -p "$WALLPAPER_DIR"
fi

# Ensure awww-daemon is running
if ! pgrep -x "awww-daemon" > /dev/null; then
    awww-daemon &
    sleep 0.5
fi

# Find all wallpapers in Pictures (including subdirectories like Wallpapers/)
mapfile -t WALLPAPERS < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.gif" \))

if [[ ${#WALLPAPERS[@]} -eq 0 ]]; then
    notify "Wallpaper Error" "No images found in $WALLPAPER_DIR"
    exit 1
fi

# Pick a random wallpaper
RANDOM_WALL="${WALLPAPERS[$RANDOM % ${#WALLPAPERS[@]}]}"

# Apply wallpaper with awww
awww img "$RANDOM_WALL"

# Sync with hyprlock & system wallpaper path
cp "$RANDOM_WALL" /home/Sakura/.config/hypr/wallpaper.jpg 2>/dev/null

notify "Wallpaper Changed" "$(basename "$RANDOM_WALL")"
