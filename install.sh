#!/bin/bash
. /etc/os-release
if [[ "$ID" == "arch" || "$ID_LIKE" == *"arch"* ]]; then
    yay
    yay -S sway swaybg swaylock swayidle dunst kitty waybar wlogout grim wl-clipboard cliphist brightnessctl libnotify rofi
    sleep 2
    echo "sway installed! copying dotfiles."

elif [[ "$ID" == "debian" || "$ID_LIKE" == *"debian"* ]]; then
    sudo apt update
    sudo apt install sway swaybg swaylock swayidle dunst kitty waybar wlogout grim wl-clipboard cliphist brightnessctl libnotify-bin rofi
    sleep 2
    echo "sway installed! copying dotfiles."

elif [[ "$ID" == "fedora" || "$ID_LIKE" == *"fedora"* ]]; then
    sudo dnf update
    sudo dnf install sway swaybg swaylock swayidle dunst kitty waybar wlogout grim wl-clipboard cliphist brightnessctl libnotify rofi
    sleep 2
    echo "sway installed! copying dotfiles."

else
    echo "Your distro isn't currently supported, dotfiles will be copied to '~/.config/'"
    echo "Please refer to your distor's pkg manager, and install the following pkgs manually."
    sleep 5
    echo "sway swaybg swaylock swayidle dunst kitty waybar wlogout grim wl-clipboard cliphist brightnessctl libnotify-bin rofi"
fi

sleep 5

echo "Cloning dotfiles from github..."

git clone https://github.com/birmorezik/morsway.git morsway

cp dunst ~/.config/
cp rofi ~/.config/
cp kitty ~/.config/
cp -r sway ~/.config/
cp -r waybar ~/.config/

if [ test -d ~/Pictures/wall/]; then
    cp wall.jpeg ~/Pictures/wall/
else
    mkdir -p ~/Pictures/wall/
fi

rm -rf $PWD/morsway/

echo "morsway dotfiles for sway / swayfx installed!"
