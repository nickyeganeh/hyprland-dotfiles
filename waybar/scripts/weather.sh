#!/bin/bash

# Cache file
CACHE_FILE="/tmp/waybar-weather-cache.json"
CACHE_MAX_AGE=1800  # 30 minutes

get_weather_icon() {
    local code="$1"
    # Weather codes based on common patterns
    case "$code" in
        0|1) echo "󰖙" ;;  # Clear/Sunny
        2|3) echo "󰖐" ;;  # Partly cloudy/Cloudy
        45|48) echo "󰖑" ;;  # Fog
        51|53|55|56|57|61|63|65|66|67|80|81|82) echo "󰖗" ;;  # Rain/Drizzle
        71|73|75|77|85|86) echo "󰖘" ;;  # Snow
        95|96|99) echo "󰖓" ;;  # Thunderstorm
        *) echo "󰖕" ;;  # Default
    esac
}

update_weather() {
    # Get location from IP
    local geo=$(curl -sf --max-time 3 'https://ipapi.co/json/' 2>/dev/null)
    
    if [ -z "$geo" ]; then
        return 1
    fi
    
    local lat=$(echo "$geo" | jq -r '.latitude' 2>/dev/null)
    local lon=$(echo "$geo" | jq -r '.longitude' 2>/dev/null)
    local city=$(echo "$geo" | jq -r '.city' 2>/dev/null)
    
    if [ -z "$lat" ] || [ "$lat" = "null" ]; then
        return 1
    fi
    
    # Get weather data using coordinates
    local weather_data=$(curl -sf --max-time 3 "https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current=temperature_2m,weather_code&temperature_unit=fahrenheit" 2>/dev/null)
    
    if [ -n "$weather_data" ]; then
        local temp=$(echo "$weather_data" | jq -r '.current.temperature_2m' 2>/dev/null)
        local code=$(echo "$weather_data" | jq -r '.current.weather_code' 2>/dev/null)
        
        if [ -n "$temp" ] && [ "$temp" != "null" ]; then
            local icon=$(get_weather_icon "$code")
            local location="${city:-Unknown}"
            
            # Map weather codes to descriptions
            local condition="Clear"
            case "$code" in
                0|1) condition="Clear" ;;
                2|3) condition="Cloudy" ;;
                45|48) condition="Foggy" ;;
                51|53|55|56|57|61|63|65|66|67|80|81|82) condition="Rainy" ;;
                71|73|75|77|85|86) condition="Snowy" ;;
                95|96|99) condition="Stormy" ;;
            esac
            
            # Round temperature to whole number
            temp=$(printf "%.0f" "$temp")
            
            jq -nc --arg text "$icon ${temp}°F" --arg tooltip "$location - $condition" \
                '{text: $text, tooltip: $tooltip}' > "$CACHE_FILE"
            return 0
        fi
    fi
    
    return 1
}

# Check if cache exists and is recent
if [ -f "$CACHE_FILE" ]; then
    cache_age=$(($(date +%s) - $(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 9999)))
    if [ $cache_age -lt $CACHE_MAX_AGE ]; then
        cat "$CACHE_FILE"
        exit 0
    fi
fi

# Try to update weather
if update_weather; then
    cat "$CACHE_FILE"
    exit 0
fi

# If update failed, show cached or placeholder
if [ -f "$CACHE_FILE" ]; then
    cat "$CACHE_FILE"
else
    echo '{"text":"󰖕 --°F","tooltip":"Weather unavailable"}'
fi
