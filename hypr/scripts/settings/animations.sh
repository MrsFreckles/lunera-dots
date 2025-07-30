#!/bin/bash

# Paths and directories
ANIM_DIR="$HOME/.config/hypr/scripts/settings/animations"          # Directory containing animation config files
TARGET_CONF="$HOME/.config/hypr/.animations.conf"                  # Target file that Hyprland sources
CHOICE_FILE="$HOME/.config/hypr/scripts/settings/.last_animation"  # File storing last selected config name

# Find all .conf files and sort them
mapfile -t FILES < <(find "$ANIM_DIR" -type f -iname "*.conf" | sort)

# Build option list from filenames
OPTIONS=()
for file in "${FILES[@]}"; do
    OPTIONS+=("$(basename "$file")")
done

# Load last selected item if available
DEFAULT=$(cat "$CHOICE_FILE" 2>/dev/null)

# Show Wofi menu
SELECTED=$(printf '%s\n' "${OPTIONS[@]}" | wofi -n --dmenu --prompt "Choose animation" --preselect "$DEFAULT")

# Exit if nothing was selected
[ -z "$SELECTED" ] && exit 0

# Find and apply the selected file
for file in "${FILES[@]}"; do
    if [ "$(basename "$file")" = "$SELECTED" ]; then
        cp "$file" "$TARGET_CONF"                 # Replace target config with selected one
        echo "$SELECTED" > "$CHOICE_FILE"         # Save selection
        hyprctl reload                            # Reload Hyprland config
        notify-send "Hyprland" "Animation loaded: $SELECTED"
        exit 0
    fi
done

# Fallback error notification
notify-send "Error" "Animation wasn't able to be loaded."
exit 1

