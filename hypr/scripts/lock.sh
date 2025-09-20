grim -o eDP-1 /tmp/lock_left.png
grim -o HDMI-A-1 /tmp/lock_right.png

magick /tmp/lock_left.png  -scale 20% -blur 0x2 -resize 500% /tmp/lock_left_blur.png
magick /tmp/lock_right.png -scale 20% -blur 0x2 -resize 500% /tmp/lock_right_blur.png

magick +append /tmp/lock_left_blur.png /tmp/lock_right_blur.png ~/.cache/screenlock.png

hyprlock

