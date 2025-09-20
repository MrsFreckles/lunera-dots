#!/bin/bash
WALLPAPER_DIR="$HOME/.config/hypr/wallpapers/"
ASHELL_CONFIG="$HOME/.config/ashell/config.toml"

# --- Helper to list wallpapers ---
menu() {
    find "${WALLPAPER_DIR}" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) | while read -r path; do
        filename=$(basename "$path")
        echo "$filename::$path"
    done
}

# --- Main ---
main() {
    # Pick wallpaper via wofi
    choice=$(menu | cut -d ':' -f1 | wofi -n --dmenu --prompt "Select Wallpaper:")
    selected_wallpaper=$(menu | grep "^$choice::" | cut -d ':' -f3-)
    
    echo $selected_wallpaper
    
    # Play wallpaper change sound
    mpv --no-terminal --really-quiet "/home/luna/.config/hypr/scripts/settings/umamusume.mp3" &

    # Set wallpaper
    swww img "$selected_wallpaper" --transition-type any --transition-fps 60 --transition-duration .5

    # Run pywal
    wal -i "$selected_wallpaper" -n --cols16
    pywal-discord -t default

    # Update Dunst
    background=$(grep '^background=' ~/.cache/wal/colors.properties | cut -d '=' -f2)
    color9=$(grep '^color9=' ~/.cache/wal/colors.properties | cut -d '=' -f2)
    cat > ~/.config/dunst/dunstrc <<EOF
[global]
background = "$background"
foreground = "#c7c2c5"
frame_color = "$color9"
timeout = 6
padding = 10
horizontal_padding = 10
corner_radius = 8
transparency = 10
script = ~/.config/dunst/scripts/play-notif.sh

[urgency_low]
background = "$background"
foreground = "#9b9097"
frame_color = "$color9"

[urgency_normal]
background = "$background"
foreground = "#c7c2c5"
frame_color = "$color9"

[urgency_critical]
background = "$color9"
foreground = "#c7c2c5"
frame_color = "$color9"
EOF
    killall dunst && dunst -config ~/.config/dunst/dunstrc &


    # Update Kitty theme
    cp ~/.cache/wal/colors-kitty.conf ~/.config/kitty/current-theme.conf

    # Update Cava
    color1=$(awk 'match($0, /color2=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    color2=$(awk 'match($0, /color3=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '$color1'/" ~/.config/cava/config
    sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '$color2'/" ~/.config/cava/config
    pkill -USR2 cava 2>/dev/null

    # --- Update ashell appearance in TOML ---
    colors=(background color1 color2 color7 color8 color9)
    for c in "${colors[@]}"; do
        val=$(grep "^$c=" ~/.cache/wal/colors.properties | cut -d '=' -f2)
        sed -i "/^$c=/d" ~/.cache/wal/colors.properties
        eval "$c=$val"
    done

    # Replace [appearance] section in TOML without touching other sections
    awk -v bg="$background" -v c1="$color1" -v c2="$color2" -v c7="$color7" -v c8="$color8" -v c9="$color9" '
    BEGIN {in_appearance=0}
    /^\[appearance\]/ {print; in_appearance=1; next}
    /^\[.*\]/ {in_appearance=0}
    {
        if(in_appearance){
            if($1 ~ /background_color|primary_color|secondary_color|success_color|danger_color|text_color/){
                next
            }
        }
        print
    }
    END{
        # Append updated colors at end of [appearance]
        print "background_color = \"" bg "\""
        print "primary_color = \"" c9 "\""
        print "secondary_color = \"" c8 "\""
        print "success_color = \"" c2 "\""
        print "danger_color = \"" c1 "\""
        print "text_color = \"" c7 "\""
    }
    ' "$ASHELL_CONFIG" > "${ASHELL_CONFIG}.tmp"
    mv "${ASHELL_CONFIG}.tmp" "$ASHELL_CONFIG"

    # Reload ashell
    killall ashell 2>/dev/null && ashell

    # Reload Waybar
    killall waybar 2>/dev/null && waybar &
}

main

