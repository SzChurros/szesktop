#!/bin/bash

echo "This installator will replace the configs in ~/.config for"
echo "dunst, i3, picom, polybar and rofi."
echo "It also will put and rofi-scripts folder in ~."
echo "Proceed? y/n"
read optioninput
if [ $optioninput = "n" ]; then
    exit 0
fi

rm -r ~/.config/i3
cp -r config/i3 ~/.config/i3

rm -r ~/.config/dunst
cp -r config/dunst ~/.config/dunst

rm -r ~/.config/picom
cp -r config/picom ~/.config/picom

rm -r ~/.config/rofi
cp -r config/rofi ~/.config/rofi

cp -r rofi-scripts ~/rofi-scripts

echo "If you are on a laptop enter 'laptop': "
read optioninput
echo $optioninput

rm -r ~/.config/polybar
mkdir ~/.config/polybar

if [ $optioninput = "laptop" ]; then
    cp config/polybar/laptop.ini ~/.config/polybar/config.ini
else
    cp config/polybar/pc.ini ~/.config/polybar/config.ini
fi

echo "Copying executable..."
sudo cp szesktop /usr/local/bin/szesktop

echo "Do you want a SDDM .desktop file? y/n"
read optioninput

if [ $optioninput = "y" ]; then
    sudo cp szesktop.desktop /usr/share/xsessions/szesktop.desktop
fi

echo "Do you want a tty start file (~/ttyszesk)? y/n"
read optioninput

if [ $optioninput = "y" ]; then
    cp ttyszesk ~/ttyszesk
fi
