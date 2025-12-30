#!/bin/bash

# Get current brightness percentage
brightness=$(brightnessctl get 2>/dev/null)
max_brightness=$(brightnessctl max 2>/dev/null)

if [ -z "$brightness" ] || [ -z "$max_brightness" ]; then
    echo '{"text":"󰛩","tooltip":"Brightness unavailable"}'
    exit 0
fi

# Calculate percentage
percent=$((brightness * 100 / max_brightness))

# Choose icon based on brightness level (sun icons)
if [ $percent -ge 90 ]; then
    icon="󰛨"  # Full brightness sun
elif [ $percent -ge 70 ]; then
    icon="󱩖"  # High brightness
elif [ $percent -ge 50 ]; then
    icon="󱩕"  # Medium-high brightness
elif [ $percent -ge 30 ]; then
    icon="󱩔"  # Medium brightness
elif [ $percent -ge 10 ]; then
    icon="󱩓"  # Low brightness
else
    icon="󱩐"  # Very low brightness
fi

echo "{\"text\":\"$icon\",\"tooltip\":\"Brightness: $percent%\"}"
