#!/bin/bash
# ~/.config/rofi/scripts/launcher.sh

OPTIONS="🎵 Audio Menu\n📱 Other App\n🔧 Settings"

CHOICE=$(echo -e "$OPTIONS" | rofi -dmenu -i -p "Quick Actions")

case "$CHOICE" in
"🎵 Audio Menu")
  ~/.config/waybar/scripts/audio-menu.sh
  ;;
  # Add other options here
esac
