> [!WARNING]
> The installation scripts REPLACE EXISTING CONFIGS to those found in the config folder in the repo

# Szesktop

An minimalist DE based on i3wm and [szcheme](https://github.com/SzChurros/szcheme).

# Installation

If you use `doas` modify `install.sh`, and rofi `power` script.

### Devuan and Debian based distros

```sh
sudo apt update

sudo apt install \
i3-wm \
i3lock \
rofi \
dunst \
feh \
polybar \
ksnip \
network-manager-gnome \
fonts-jetbrains-mono \
xorg \
xinit \
x11-xserver-utils \
xclip \
picom \
rofimoji \
sxhkd
```

### Artix and Arch based distros

```sh
sudo pacman -Syu \
i3-wm \
i3lock \
rofi \
rofimoji \
dunst \
feh \
polybar \
ksnip \
network-manager-applet \
ttf-jetbrains-mono \
xorg-server \
xorg-xinit \
xorg-xrandr \
xclip \
picom \
sxhkd
```

### Recommended programs:
```plaintext
Thunar - file manager
Kitty - terminal
pavucontrol - audio control
xed - text editor
```

-----

Read `install.sh` and then run it.


# Screenshots

![screenshot0](screenshots/ksnip_20261211-110034.png)
