#!/usr/bin/env bash

cap=$(cat /sys/class/power_supply/bq27411-0/capacity)
stat=$(cat /sys/class/power_supply/bq27411-0/status)

# Default icon
icon="󰁹"
class="normal"

if [ "$stat" = "Charging" ] || [ "$stat" = "Full" ]; then
    icon="󰂄"
    class="charging"
else
    if [ "$cap" -ge 90 ]; then icon="󰁹";
    elif [ "$cap" -ge 80 ]; then icon="󰂁";
    elif [ "$cap" -ge 70 ]; then icon="󰂀";
    elif [ "$cap" -ge 60 ]; then icon="󰁿";
    elif [ "$cap" -ge 50 ]; then icon="󰁾";
    elif [ "$cap" -ge 40 ]; then icon="󰁽";
    elif [ "$cap" -ge 30 ]; then icon="󰁼"; class="warning";
    elif [ "$cap" -ge 20 ]; then icon="󰁻"; class="warning";
    elif [ "$cap" -ge 10 ]; then icon="󰁺"; class="critical";
    else icon="󰂎"; class="critical";
    fi
fi

# Print JSON
echo "{\"text\": \"$icon $cap%\", \"alt\": \"$class\", \"tooltip\": \"Battery: $cap%\nStatus: $stat\", \"class\": \"$class\"}"
