#!/bin/env bash

# Directory containing your wallpapers
WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"

# Find all image files (common formats) in the wallpaper directory
mapfile -t FILES < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.bmp" \) | sort)

# Build the selection menu entries: start with "[ default ]" as an option to remove wallpaper
OPTIONS=("[ default ]")
for file in "${FILES[@]}"; do
    OPTIONS+=("$(basename "$file")")  # Show only the filename, not the full path
done

# Show the menu using wofi in dmenu mode, without loading global config
SELECTED=$(printf '%s\n' "${OPTIONS[@]}" | wofi --dmenu -n --prompt "Wallpaper wählen")

# If nothing was selected (menu closed or canceled), exit
[ -z "$SELECTED" ] && exit 0

# If the user selected "[ default ]", just ensure swaybg is stopped and exit
if [ "$SELECTED" = "[ default ]" ]; then
    pkill -INT -x swaybg
    exit 0
fi

# Loop through found files and match selected filename
for file in "${FILES[@]}"; do
    if [ "$(basename "$file")" = "$SELECTED" ]; then
        # Set selected wallpaper using swaybg in "fill" mode
        swaybg -m fill -i "$file"
        break
    fi
done
