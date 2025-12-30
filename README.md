# My Hyprland Rice 🌾

Personal configuration files for my Hyprland setup on Omarchy Linux.

## 🖥️ Setup Details

- **OS**: Omarchy Linux (Arch-based)
- **WM**: Hyprland
- **Bar**: Waybar
- **Terminal**: Kitty
- **Theme**: Custom

## 📁 Contents

- `hypr/` - Hyprland window manager configuration
  - `hyprland.conf` - Main configuration
  - `bindings.conf` - Keybindings (SUPER+SHIFT+S for screenshots, etc.)
  - `monitors.conf` - Display configuration
  - `input.conf` - Input device settings
  - `looknfeel.conf` - Visual settings and animations
  - `hypridle.conf`, `hyprlock.conf` - Idle and lock screen
  - `autostart.conf` - Startup applications

- `waybar/` - Status bar configuration
  - `config.jsonc` - Waybar modules and settings
  - `style.css` - Waybar styling
  - `scripts/` - Custom scripts
    - `weather.sh` - Weather widget using open-meteo API
    - `brightness.sh` - Brightness indicator with dynamic icons

## ✨ Features

- **Workspace Animations**: Smooth sliding transitions
- **Music Player Integration**: Spotify, Brave, Firefox support with media controls
- **System Monitoring**: RAM, CPU, GPU usage
- **Weather Widget**: Real-time weather with location
- **Dynamic Brightness**: Icons that change based on brightness level
- **Custom Keybindings**: Screenshot, window management, app launching
- **Drag-to-Resize**: Resize windows by dragging edges
- **Cursor Theme**: Breeze Dark

## 🎨 Waybar Modules

- Workspaces indicator
- Music player (mpris) with Nerd Font icons
- Audio control (pulseaudio)
- Weather display
- System resources (RAM, CPU, GPU)
- Network status
- Battery with time remaining
- Brightness control
- Bluetooth

## 🚀 Installation

1. Clone this repository
2. Backup your existing configs
3. Copy the files to `~/.config/`
4. Reload Hyprland: `hyprctl reload`

## 📸 Screenshots

*(Add your screenshots here)*

## 🔧 Dependencies

- hyprland
- waybar
- brightnessctl
- playerctl
- pamixer
- grim
- slurp
- wl-clipboard
- nvidia-smi (for GPU monitoring)
- jq
- curl
- Nerd Fonts

---

*Last updated: December 29, 2025*
