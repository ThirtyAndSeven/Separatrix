#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="org.kde.separatrix"
PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/package"
INSTALL_DIR="$HOME/.local/share/plasma/wallpapers/$PLUGIN_ID"

case "${1:-install}" in
    install)
        echo "Installing Separatrix wallpaper..."
        mkdir -p "$INSTALL_DIR"
        cp -r "$PACKAGE_DIR"/* "$INSTALL_DIR/"
        echo "Installed to $INSTALL_DIR"
        echo "Restart Plasma to apply: systemctl --user restart plasma-plasmashell"
        ;;
    remove|uninstall)
        echo "Removing Separatrix wallpaper..."
        rm -rf "$INSTALL_DIR"
        echo "Removed. Restart Plasma: systemctl --user restart plasma-plasmashell"
        ;;
    update)
        echo "Updating Separatrix wallpaper..."
        rm -rf "$INSTALL_DIR"
        mkdir -p "$INSTALL_DIR"
        cp -r "$PACKAGE_DIR"/* "$INSTALL_DIR/"
        echo "Updated. Restart Plasma: systemctl --user restart plasma-plasmashell"
        ;;
    *)
        echo "Usage: $0 [install|remove|update]"
        exit 1
        ;;
esac
