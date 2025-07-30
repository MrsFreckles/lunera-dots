#!/bin/env bash

SETTINGS_DIR="$HOME/.config/hypr/scripts/settings"

# Finde alle .sh-Dateien und sortiere sie
mapfile -t FILES < <(find "$SETTINGS_DIR" -type f -iname "*.sh" | sort)

OPTIONS=("exit")
for file in "${FILES[@]}"; do
    OPTIONS+=("$(basename "$file")")
done

# Menü anzeigen
SELECTED=$(printf '%s\n' "${OPTIONS[@]}" | wofi --dmenu -n --prompt "Settings")

# Abbrechen oder exit
[ -z "$SELECTED" ] && exit 0
[ "$SELECTED" = "exit" ] && exit 0

# Passendes Skript ausführen
for file in "${FILES[@]}"; do
    if [ "$(basename "$file")" = "$SELECTED" ]; then
        bash "$file"
        break
    fi
done

