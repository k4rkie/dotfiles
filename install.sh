#!/usr/bin/env bash

# Super simple install script to force-symlink dotfiles
# WARNING: This will overwrite existing configurations!

DOTFILES_DIR="$HOME/dotfiles"
CONFIG_DIR="$HOME/.config"

echo "Creating symlinks in $CONFIG_DIR..."
mkdir -p "$CONFIG_DIR"

# Core config directories
configs=(
    dms environment.d foot fastfetch hypr mako mango mpv nvim quickshell rofi 
    swayosd wallust waybar yazi zathura zed
)

for config in "${configs[@]}"; do
    # Remove existing directory/file if it exists to ensure a clean symlink
    rm -rf "$CONFIG_DIR/$config"
    ln -sfn "$DOTFILES_DIR/$config" "$CONFIG_DIR/$config"
    echo "Linked ~/.config/$config"
done

echo "Creating home directory symlinks..."

# Scripts
rm -rf "$HOME/scripts"
ln -sfn "$DOTFILES_DIR/scripts" "$HOME/scripts"
echo "Linked ~/scripts"

# Zsh
rm -f "$HOME/.bashrc"
ln -sfn "$DOTFILES_DIR/bash/.bashrc" "$HOME/.bashrc"
echo "Linked ~/.bashrc"

# Tmux
rm -f "$HOME/.tmux.conf"
ln -sfn "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
echo "Linked ~/.tmux.conf"

# Mango session systemd units: start DMS and XDG autostart with the session
SYSTEMD_WANTS_DIR="$CONFIG_DIR/systemd/user/mango-session.target.wants"
mkdir -p "$SYSTEMD_WANTS_DIR"
ln -sfn /usr/lib/systemd/user/dms.service "$SYSTEMD_WANTS_DIR/dms.service"
ln -sfn /usr/lib/systemd/user/xdg-desktop-autostart.target "$SYSTEMD_WANTS_DIR/xdg-desktop-autostart.target"
echo "Enabled dms.service and xdg-desktop-autostart.target in mango-session.target"

# Reload user systemd if it is running
systemctl --user daemon-reload 2>/dev/null || true

echo "Installation complete!"
