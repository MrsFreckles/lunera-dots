## Manual is outdated, please dont rely on this!!

### These hyprland dotfiles can only be installed on arch linux or any arch based distrobution. It is posible to install them on other distros, such as openSUSE Tumbleweed, but issues will be prominent.

### These instruction have NOT been tested, please use the install script, thank you!

First of all, you need to install some packages. Run these command in a terminal of your choice:

```zsh
sudo pacman -S neofetch thunar dunst kvantum rofi swaylock waybar wofi ccache qt6ct qt6-wayland qt5-graphicaleffects qt5-svg qt5-quickcontrols2 zsh firefox kitty swaybg brightnessctl pamixer pacman-contrib
```

```zsh
yay -S hyprland-git nwg-look wlogout picom ttf-jetbrains-mono-nerd catppuccin-gtk-theme-macchiato papirus-folders sddm-git noto-fonts
```

Next, git clone this repo and move all folders apart from Screenshots to ~/.config and home.jpg to ~/Pictures

Restart your device then select hyprland from the sddm login, you should boot into hyprland

---


You can look through ~/.config/hypr/keybinds.conf to see the remainder of keybinds

---