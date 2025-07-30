#!/bin/bash

# Pfade und Verzeichnisse
OPACITY_DIR="$HOME/.config/hypr/scripts/settings/opacity"         # Verzeichnis mit Opacity-Konfigurationen
TARGET_CONF="$HOME/.config/hypr/.opacity.conf"                    # Zielkonfigurationsdatei, die Hyprland einliest
CHOICE_FILE="$HOME/.config/hypr/scripts/settings/.last_opacity"   # Datei zur Speicherung der letzten Auswahl

# Alle .conf-Dateien finden und sortieren
mapfile -t FILES < <(find "$OPACITY_DIR" -type f -iname "*.conf" | sort)

# Optionen aus Dateinamen bauen
OPTIONS=()
for file in "${FILES[@]}"; do
    OPTIONS+=("$(basename "$file")")
done

# Letzte Auswahl laden, falls vorhanden
DEFAULT=$(cat "$CHOICE_FILE" 2>/dev/null)

# Wofi-Menü anzeigen
SELECTED=$(printf '%s\n' "${OPTIONS[@]}" | wofi -n --dmenu --prompt "Choose opacity profile" --preselect "$DEFAULT")

# Beenden, wenn nichts ausgewählt wurde
[ -z "$SELECTED" ] && exit 0

# Gewählte Datei finden und anwenden
for file in "${FILES[@]}"; do
    if [ "$(basename "$file")" = "$SELECTED" ]; then
        cp "$file" "$TARGET_CONF"                 # Zielkonfiguration überschreiben
        echo "$SELECTED" > "$CHOICE_FILE"         # Auswahl speichern
        hyprctl reload                            # Änderungen übernehmen
        notify-send "Hyprland" "Opacity profile loaded: $SELECTED"
        exit 0
    fi
done

# Fehlerausgabe, falls etwas schiefläuft
notify-send "Error" "Opacity profile wasn't able to be loaded."
exit 1

