# 📱 OnePlus 6T (SDM845) • Hyprland Mobile Rice

<div align="center">

![Hyprland](https://img.shields.io/badge/Hyprland-0.55+-89b4fa?style=for-the-badge&logo=hyprland&logoColor=1e1e2e)
![Linux](https://img.shields.io/badge/Arch_Linux_ARM-aarch64-1793d1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Theme](https://img.shields.io/badge/Theme-Catppuccin_Mocha-cba6f7?style=for-the-badge&logo=mocha&logoColor=1e1e2e)
![Status](https://img.shields.io/badge/Status-Optimized_%26_Battery_Friendly-a6e3a1?style=for-the-badge)

*A modern, battery-efficient, touch-optimized **Hyprland + Waybar + Hyprlock** rice configured specifically for **Linux on Mobile (OnePlus 6T / Qualcomm SDM845 / postmarketOS / Kupfer Linux)**.*

[Features](#-key-features) • [Screenshots](#-screenshots) • [Keybindings](#-keyboard-shortcuts--combos) • [Installation](#-installation) • [Mobile Optimizations](#-mobile--hardware-optimizations)

</div>

---

## 📸 Screenshots

<div align="center">

### 🌟 Desktop & High-DPI Waybar (60px Rounded Pill Layout)
![Waybar Preview](screenshots/waybar_preview.jpeg)

### 📱 Full Interface Overview
![Desktop Preview](screenshots/desktop_preview.jpeg)

</div>

---

## ✨ Key Features

- 🎨 **Catppuccin Mocha Palette**: Unified aesthetic across Hyprland, Waybar, Wofi launcher, Hyprlock, and Foot terminal.
- ⚡ **0% Idle CPU Waybar Architecture**:
  - Replaced high-overhead polling shell & python subshells with event-driven native C++ modules (`hyprland/workspaces`, `cpu`, `memory`).
  - Waybar CPU usage reduced by **50x** (from 12% down to **<0.2%**), giving **97.8% idle CPU free**.
  - Solid, clean **60px rounded pill containers (`border-radius: 16px`)** without brackets or visual artifacts.
- 🔒 **Touch-Optimized Glassmorphic Hyprlock**:
  - Blurred wallpaper background (`blur_passes = 3`), 12-hour AM/PM clock, user profile greeting, and styled password prompt.
- ⌨️ **Integrated On-Screen Virtual Keyboard (`wvkbd-deskintl`)**:
  - Runs in `--hidden` background daemon mode for instant response.
  - Automatically unhides on top of the lock screen using `SIGUSR2` IPC signals.
  - Toggled anytime via the **Hardware Power Button (`XF86PowerOff`)** or on-screen shortcuts.
- 🔵 **Custom Wofi Bluetooth UI (`bluetoothctl`)**:
  - Native `bluetoothctl` backend replacing heavy GTK Blueman applets.
  - Power toggle, live 7-second device scanning, connection, disconnection, and pairing management.
- 🖼️ **Dynamic Wallpaper Switcher (`awww`)**:
  - Fast, resource-friendly `awww-daemon` backend.
  - Single tap shortcut (**`SUPER + W`**) randomly shuffles wallpapers from `~/Pictures/Wallpapers` and automatically syncs with Hyprlock!
- 👆 **Touchscreen & Hardware Tuning**:
  - `transform = 1` hardware display & touchscreen calibration for OnePlus 6T (DSI-1 panel, 2340x1080).
  - 3-finger horizontal touchscreen swipe gestures to switch workspaces smoothly.

---

## ⌨️ Keyboard Shortcuts & Combos

| Shortcut / Key | Action | Description |
|---|---|---|
| **`SUPER + Q`** | Launch Terminal | Opens `foot` terminal |
| **`SUPER + R`** | App Launcher | Opens `wofi --show drun` |
| **`SUPER + E`** | File Manager | Opens `thunar` |
| **`SUPER + C`** | Close Window | Closes focused active window |
| **`SUPER + V`** | Toggle Float | Switches window between tiling & floating |
| **`SUPER + L`** | Lock Screen | Launches touch-optimized `hyprlock` |
| **`SUPER + W`** | Change Wallpaper | Randomly sets a new wallpaper with `awww` |
| **`SUPER + 1` .. `5`** | Switch Workspace | Switches directly to Workspaces 1 through 5 |
| **`SUPER + SHIFT + 1` .. `5`**| Move Window | Moves focused window to Workspace 1..5 |
| **`SUPER + Tab`** | Next Workspace | Cycles forward through workspaces |
| **`SUPER + SHIFT + Tab`** | Previous Workspace | Cycles backward through workspaces |
| **`Hardware Power Button`** | Toggle Keyboard | Shows / hides `wvkbd-deskintl` virtual keyboard |
| **`3-Finger Touch Swipe`** | Workspace Swipe | Seamless touchscreen workspace navigation |

---

## 📁 Repository Structure

```text
├── hypr/
│   ├── hyprland.lua       # Main Hyprland 0.55+ Lua configuration
│   ├── hyprlock.conf      # Catppuccin glassmorphic lock screen configuration
│   └── wallpaper.jpg      # Default Catppuccin wallpaper
├── waybar/
│   ├── compile_waybar.py  # Zero-CPU Waybar compiler & style generator
│   ├── config             # Compiled 60px Waybar configuration
│   └── style.css          # Catppuccin Mocha stylesheet
├── bin/
│   ├── battery.sh         # Dynamic UPower battery status script
│   ├── change-wallpaper.sh# Random wallpaper switcher via awww
│   ├── screen-lock.sh     # Hyprlock + wvkbd SIGUSR2 integration wrapper
│   ├── volume.sh          # WirePlumber / PipeWire audio script
│   └── rofi-menus/
│       ├── bluetooth-manager.sh # Wofi + bluetoothctl custom manager
│       └── power_menu.sh        # Wofi power & session control menu
├── wofi/                  # Wofi launcher styling & configuration
├── foot/                  # Foot terminal Catppuccin configuration
├── mako/                  # Mako notification daemon configuration
├── screenshots/           # UI previews & screenshot gallery
└── install.sh             # 1-Click automated installation script
```

---

## 🚀 Installation

### 1. Clone the repository:
```bash
git clone https://github.com/SkAbdulZahiruddin/<REPO_NAME>.git ~/rice
cd ~/rice
```

### 2. Run the automated installer:
```bash
chmod +x install.sh
./install.sh
```

### 3. Reload Hyprland:
```bash
hyprctl reload
```

---

## 🔧 Mobile & Hardware Optimizations

### Qualcomm Snapdragon 845 (OnePlus 6T) Bluetooth Reset
If the serial bus crashes upon cold reboot, rebind the `qcom_geni_serial` platform driver:
```bash
echo 898000.serial | sudo tee /sys/bus/platform/drivers/qcom_geni_serial/unbind
echo 898000.serial | sudo tee /sys/bus/platform/drivers/qcom_geni_serial/bind
sudo systemctl restart bootmac-bluetooth.service bluetooth.service
```

### Display Orientation & Touch Calibration
The OnePlus 6T DSI panel is natively portrait with landscape framebuffer. In `hypr/hyprland.lua`:
```lua
hl.monitor({
    output    = "DSI-1",
    mode      = "preferred",
    position  = "auto",
    scale     = 1,
    transform = 1,
})

hl.config({
    input = {
        touchdevice = {
            transform = 1,
        },
    },
})
```

---

## 📜 License & Credits

- Configured & polished with ❤️ by **SkAbdulZahiruddin**.
- Base aesthetic inspired by **Catppuccin** & **Meowrch**.
- Distributed under the [MIT License](LICENSE).
