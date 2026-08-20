#!/usr/bin/env bash

# ==============================================================================
#   OnePlus 6T / Mobile Linux - Hyprland Rice & Dotfiles Automated Installer
#   Catppuccin Mocha • 0% Idle CPU Waybar • Touchscreen Optimized • Hyprlock
# ==============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}=====================================================${NC}"
echo -e "${GREEN}   OnePlus 6T / Mobile Linux - Hyprland Rice Setup   ${NC}"
echo -e "${BLUE}=====================================================${NC}"

# Check if running on Arch Linux / pacman system
if command -v pacman >/dev/null 2>&1; then
    echo -e "${YELLOW}[1/6] Installing core dependencies via pacman...${NC}"
    sudo pacman -S --needed --noconfirm \
        hyprland \
        hyprlock \
        waybar \
        wofi \
        foot \
        mako \
        awww \
        brightnessctl \
        pipewire \
        pipewire-pulse \
        pipewire-alsa \
        wireplumber \
        jq \
        libnotify \
        ttf-jetbrains-mono-nerd \
        noto-fonts \
        xdg-desktop-portal-hyprland

    # Install wvkbd-deskintl on-screen virtual keyboard
    if ! command -v wvkbd-deskintl >/dev/null 2>&1; then
        echo -e "${YELLOW}[2/6] Installing wvkbd-deskintl virtual keyboard...${NC}"
        if pacman -Si wvkbd >/dev/null 2>&1; then
            sudo pacman -S --needed --noconfirm wvkbd
        elif command -v yay >/dev/null 2>&1; then
            yay -S --needed --noconfirm wvkbd
        elif command -v paru >/dev/null 2>&1; then
            paru -S --needed --noconfirm wvkbd
        else
            echo -e "${YELLOW}Building wvkbd from source...${NC}"
            sudo pacman -S --needed --noconfirm base-devel wayland wayland-protocols cairo pango libxkbcommon
            TEMP_WVKBD=$(mktemp -d)
            git clone https://github.com/jjsullivan5196/wvkbd "$TEMP_WVKBD"
            make -C "$TEMP_WVKBD"
            sudo make -C "$TEMP_WVKBD" install
            rm -rf "$TEMP_WVKBD"
        fi
    else
        echo -e "${GREEN}[2/6] wvkbd-deskintl is already installed.${NC}"
    fi
fi

echo -e "${YELLOW}[3/6] Creating configuration directories...${NC}"
mkdir -p "$HOME/.config/hypr"
mkdir -p "$HOME/.config/waybar"
mkdir -p "$HOME/.config/wofi"
mkdir -p "$HOME/.config/foot"
mkdir -p "$HOME/.config/mako"
mkdir -p "$HOME/bin/rofi-menus"
mkdir -p "$HOME/Pictures/Wallpapers"

echo -e "${YELLOW}[4/6] Deploying dotfiles & configurations...${NC}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Deploy config files
cp -rf "$SCRIPT_DIR/hypr/"* "$HOME/.config/hypr/"
cp -rf "$SCRIPT_DIR/waybar/"* "$HOME/.config/waybar/"
cp -rf "$SCRIPT_DIR/wofi/"* "$HOME/.config/wofi/"
cp -rf "$SCRIPT_DIR/foot/"* "$HOME/.config/foot/"
cp -rf "$SCRIPT_DIR/mako/"* "$HOME/.config/mako/"

# Deploy custom scripts
if [ -d "$SCRIPT_DIR/bin" ]; then
    cp -rf "$SCRIPT_DIR/bin/"* "$HOME/bin/"
fi
chmod +x "$HOME/bin/"*.sh 2>/dev/null || true
chmod +x "$HOME/bin/rofi-menus/"*.sh 2>/dev/null || true

# Setup wallpaper
cp -f "$SCRIPT_DIR/hypr/wallpaper.jpg" "$HOME/Pictures/Wallpapers/catppuccin-leaves.jpg" 2>/dev/null || true
cp -f "$SCRIPT_DIR/hypr/wallpaper.jpg" "$HOME/.config/hypr/wallpaper.jpg" 2>/dev/null || true

echo -e "${YELLOW}[5/6] Compiling & Optimizing Waybar (0% Idle CPU)...${NC}"
if [ -f "$HOME/.config/waybar/compile_waybar.py" ]; then
    python3 "$HOME/.config/waybar/compile_waybar.py" || true
fi

echo -e "${YELLOW}[6/6] Ensuring PATH contains ~/bin...${NC}"
if ! grep -q 'export PATH="$HOME/bin:$PATH"' "$HOME/.bashrc" 2>/dev/null; then
    echo 'export PATH="$HOME/bin:$PATH"' >> "$HOME/.bashrc"
fi

echo -e "${BLUE}=====================================================${NC}"
echo -e "${GREEN}✨ Installation & Rice Deployment Complete!${NC}"
echo -e "${GREEN}📱 Restart Hyprland or run 'hyprctl reload' to enjoy!${NC}"
echo -e "${BLUE}=====================================================${NC}"
