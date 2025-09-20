#!/bin/bash

# Titel / Klassen
WINDOWS=("ShowcaseFastfetch" "ShowcaseCava" "ShowcasePipes" "ShowcaseClock")

# Prüfe ob Fenster laufen
is_running() {
    for class in "${WINDOWS[@]}"; do
        if pgrep -f "kitty.*--class $class" > /dev/null; then
            return 0
        fi
    done
    return 1
}

# Starte alle vier Programme
start_showcase() {
kitty --class ShowcaseCava -T "Cava" bash -c "sleep 0.2; cava" &
sleep 0.2
kitty --class ShowcasePipes -T "Pipes" bash -c "sleep 0.3; pipes.sh" &
sleep 0.2
kitty --class ShowcaseClock -T "Clock" bash -c "sleep 0.4; clock-rs" &

}

# Beende die Fenster
stop_showcase() {
    for class in "${WINDOWS[@]}"; do
        pgrep -f "kitty.*--class $class" | xargs -r kill
        sleep 0.1
    done
}

# Toggle
if is_running; then
    stop_showcase
else
    start_showcase
fi

