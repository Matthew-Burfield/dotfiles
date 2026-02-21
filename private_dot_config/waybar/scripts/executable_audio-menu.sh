#!/bin/bash
# ~/.config/waybar/scripts/audio-menu.sh

# Get current default sink
CURRENT_SINK=$(pactl get-default-sink)

# Function to get sink name for display
get_sink_name() {
  pactl list sinks | grep -A 1 "Name: $1" | grep "Description:" | cut -d' ' -f2-
}

# Find your specific sinks - you may need to adjust these patterns
HEADPHONES=$(pactl list short sinks | grep -i -E "(headphone|headset)" | head -1 | cut -f2)
SPEAKERS=$(pactl list short sinks | grep -i -E "(speaker|analog)" | head -1 | cut -f2)

# Fallback: if specific patterns don't work, list all sinks for manual selection
if [[ -z "$HEADPHONES" || -z "$SPEAKERS" ]]; then
  echo "Auto-detection failed. Available sinks:"
  pactl list short sinks
  exit 1
fi

# Create menu options with status indicators
OPTIONS=""
if [[ "$CURRENT_SINK" == "$HEADPHONES" ]]; then
  OPTIONS+="🎧 Headphones (active)\n"
else
  OPTIONS+="🎧 Headphones\n"
fi

if [[ "$CURRENT_SINK" == "$SPEAKERS" ]]; then
  OPTIONS+="🔊 Speakers (active)\n"
else
  OPTIONS+="🔊 Speakers\n"
fi

OPTIONS+="🔊 Volume Control\n"
OPTIONS+="⚙️ Open PulseAudio Control"

# Show menu
CHOICE=$(echo -e "$OPTIONS" | rofi -dmenu -i -p "Audio Output" -theme-str 'window {width: 300px;} listview {lines: 4;}')

case "$CHOICE" in
"🎧 Headphones"*)
  pactl set-default-sink "$HEADPHONES"
  notify-send "Audio" "Switched to Headphones" -i audio-headphones
  ;;
"🔊 Speakers"*)
  pactl set-default-sink "$SPEAKERS"
  notify-send "Audio" "Switched to Speakers" -i audio-speakers
  ;;
"🔊 Volume Control")
  # Get current volume
  CURRENT_VOLUME=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -Po '\d+(?=%)' | head -1)

  # Create volume options in 5% increments
  VOLUME_OPTIONS=""
  for vol in $(seq 0 5 100); do
    if [[ $vol -eq $CURRENT_VOLUME ]]; then
      VOLUME_OPTIONS+="🔊 ${vol}% (current)\n"
    else
      VOLUME_OPTIONS+="🔊 ${vol}%\n"
    fi
  done

  # Show volume menu
  VOLUME_CHOICE=$(echo -e "$VOLUME_OPTIONS" | rofi -dmenu -i -p "Volume: ${CURRENT_VOLUME}%" -theme-str 'window {width: 250px;} listview {lines: 10;}')

  if [[ -n "$VOLUME_CHOICE" ]]; then
    # Extract volume number from choice
    VOLUME=$(echo "$VOLUME_CHOICE" | grep -Po '\d+')
    pactl set-sink-volume @DEFAULT_SINK@ "${VOLUME}%"
    notify-send "Volume" "Set to ${VOLUME}%" -i audio-volume-high
  fi
  ;;
"⚙️  Open PulseAudio Control")
  pavucontrol &
  ;;
esac
