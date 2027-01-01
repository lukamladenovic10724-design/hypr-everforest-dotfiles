if type -q pacman
    echo "Instaliram osnovne pakete..."
    sudo pacman -S --needed --noconfirm hyprland waybar wlogout playerctl pacman-contrib fish
end

set -l bak "$HOME/backups/dotfiles-(date +%Y%m%d-%H%M%S)"
mkdir -p "$bak" ~/.config/waybar ~/.config/wlogout/icons ~/.config/hypr

for f in config.jsonc style.css
    test -f "$HOME/.config/waybar/$f"; and cp "$HOME/.config/waybar/$f" "$bak/"
    cp "waybar/$f" "$HOME/.config/waybar/$f"
end

test -f "$HOME/.config/wlogout/style.css"; and cp "$HOME/.config/wlogout/style.css" "$bak/"
cp wlogout/style.css "$HOME/.config/wlogout/style.css"
cp -f wlogout/icons/*.png "$HOME/.config/wlogout/icons/"

for f in hyprland.lua hyprland.conf autostart.sh wallpaper.sh
    test -f "hypr/$f"; and cp "hypr/$f" "$HOME/.config/hypr/$f"
    chmod +x "$HOME/.config/hypr/$f" 2>/dev/null
end

killall waybar 2>/dev/null; waybar &
echo "Gotovo. Backup je u: $bak"
