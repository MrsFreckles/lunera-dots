## Manual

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

### Apply Dotfiles

First, open kitty with Super + Enter and run:

```zsh
nwg-look
```

Select "Catppuccin-Macchiato-Standard-Blue-Dark" then press "apply". Next switch tabs to Icon Theme by pressing the buttion of the same name at the top, select Paprus-Dark, then hit apply again. you can now close all windows with Super + Q

Select macchiato and blue for both guides.

---

You can also have a look at firefox css to customize firefox more. Note not all designs work on linux

Visit the [Catppuccin github page](https://github.com/catppuccin/catppuccin) for lots more app designs!
