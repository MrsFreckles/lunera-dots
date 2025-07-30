#!/bin/bash

# Paths and directories
BLUR_DIR="$HOME/.config/hypr/scripts/settings/blur"         # Directory containing blur configs
TARGET_CONF="$HOME/.config/hypr/.blur.conf"                 # Target file Hyprland sources
CHOICE_FILE="$HOME/.config/hypr/scripts/settings/.last_blur" # File storing last selected blur profile

# Find all .conf files and sort them
mapfile -t FILES < <(find "$BLUR_DIR" -type f -iname "*.conf" | sort)

# Build option list from filenames
OPTIONS=()
for file in "${FILES[@]}"; do
    OPTIONS+=("$(basename "$file")")
done

# Load last selected item if available
DEFAULT=$(cat "$CHOICE_FILE" 2>/dev/null)

# Show Wofi menu
SELECTED=$(printf '%s\n' "${OPTIONS[@]}" | wofi -n --dmenu --prompt "Choose blur profile" --preselect "$DEFAULT")

# Exit if nothing was selected
[ -z "$SELECTED" ] && exit 0

# Find and apply the selected file
for file in "${FILES[@]}"; do
    if [ "$(basename "$file")" = "$SELECTED" ]; then
        cp "$file" "$TARGET_CONF"                # Replace target config
        echo "$SELECTED" > "$CHOICE_FILE"        # Save selection
        hyprctl reload                           # Apply changes
        notify-send "Hyprland" "Blur profile loaded: $SELECTED"
        exit 0
    fi
done

# Fallback error
notify-send "Error" "Blur profile wasn't able to be loaded."
exit 1

