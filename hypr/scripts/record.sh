#!/bin/env bash

# Aufnahme stoppen, wenn wf-recorder schon läuft
if pgrep -x "wf-recorder" > /dev/null; then
    pkill -INT -x wf-recorder
    notify-send -h string:wf-recorder:record -t 1000 "Recording Stopped"
    exit 0
fi

# ➤ Monitor auswählen
output_lines=$(hyprctl monitors | grep "Monitor" | awk '{print $2}')
selected_output=$(echo "$output_lines" | wofi --dmenu -n --prompt="Pick Monitor")

[ -z "$selected_output" ] && notify-send "Recording Cancelled" && exit 1

# ➤ Desktop-Audioquelle auswählen (monitor sources)
desktop_audio_sources=$(pactl list sources short | grep monitor | awk '{print $2}')
desktop_audio_options=$(printf "No Desktop Audio\n%s" "$desktop_audio_sources")
selected_desktop_audio=$(echo "$desktop_audio_options" | wofi --dmenu -n --prompt="Pick Desktop Audio")

[ -z "$selected_desktop_audio" ] && notify-send "Recording Cancelled" && exit 1

# ➤ Mikrofon auswählen (normale Quellen ohne "monitor")
mic_sources=$(pactl list sources short | grep -v monitor | awk '{print $2}')
mic_options=$(printf "No Microphone\n%s" "$mic_sources")
selected_mic=$(echo "$mic_options" | wofi --dmenu -n --prompt="Pick Microphone")

[ -z "$selected_mic" ] && notify-send "Recording Cancelled" && exit 1

# ➤ Virtuelle Audioquelle erstellen
pactl load-module module-null-sink sink_name=Combined

# ➤ Audioquellen verbinden
if [ "$selected_desktop_audio" != "No Desktop Audio" ]; then
    pactl load-module module-loopback sink=Combined source="$selected_desktop_audio"
fi

if [ "$selected_mic" != "No Microphone" ]; then
    pactl load-module module-loopback sink=Combined source="$selected_mic"
fi

# ➤ Aufnahme starten
notify-send -h string:wf-recorder:record -t 1000 "Recording Started"
dateTime=$(date +%m-%d-%Y-%H:%M:%S)
recording_path="$HOME/Videos/Recordings/$dateTime.mp4"
mkdir -p "$HOME/Videos/Recordings"

wf-recorder --output "$selected_output" --audio --audio-source Combined.monitor -f "$recording_path"

# ➤ Aufräumen
pactl unload-module module-loopback
pactl unload-module module-null-sink

