#!/usr/bin/env bash

# Bluetooth Manager Script using wofi & bluetoothctl

notify() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send "$1" "$2" 2>/dev/null
    fi
}

get_power_status() {
    bluetoothctl show | grep "Powered: yes" > /dev/null && echo "on" || echo "off"
}

power_status=$(get_power_status)
if [[ "$power_status" == "on" ]]; then
    power_opt="󰂲  Turn Bluetooth Off"
else
    power_opt="󰂯  Turn Bluetooth On"
fi

list_devices() {
    bluetoothctl devices | while read -r _ mac name; do
        if bluetoothctl info "$mac" | grep "Connected: yes" > /dev/null; then
            connected="󰂱 [Connected]"
        else
            connected="󰂲 [Disconnected]"
        fi
        echo "$connected $name | $mac"
    done
}

dev_list=$(list_devices)
scan_opt="󰂰  Scan for New Devices"

menu_content="$power_opt\n$scan_opt"
if [[ -n "$dev_list" ]]; then
    menu_content="$menu_content\n$dev_list"
fi

chosen=$(echo -e "$menu_content" | wofi --dmenu -i -p "󰂯 Bluetooth Manager: ")

if [[ -z "$chosen" ]]; then
    exit 0
fi

case "$chosen" in
    "$power_opt")
        if [[ "$power_status" == "on" ]]; then
            bluetoothctl power off
            notify "Bluetooth" "Bluetooth turned OFF"
        else
            rfkill unblock bluetooth
            sleep 1
            bluetoothctl power on
            notify "Bluetooth" "Bluetooth turned ON"
        fi
        ;;
    "$scan_opt")
        notify "Bluetooth" "Scanning for devices (7 seconds)..."
        bluetoothctl pairable on
        bluetoothctl --timeout 7 scan on > /dev/null
        exec "$0"
        ;;
    *)
        mac=$(echo "$chosen" | awk -F '| ' '{print $2}')
        dev_name=$(echo "$chosen" | awk -F '| ' '{print $1}' | sed 's/󰂱 \[Connected\] //' | sed 's/󰂲 \[Disconnected\] //')
        
        if [[ -z "$mac" ]]; then
            exit 0
        fi
        
        if bluetoothctl info "$mac" | grep "Connected: yes" > /dev/null; then
            action_opt="󰂲  Disconnect $dev_name\n󰂳  Forget / Unpair Device"
            act_chosen=$(echo -e "$action_opt" | wofi --dmenu -i -p "Action for $dev_name: ")
            case "$act_chosen" in
                *"Disconnect"*)
                    bluetoothctl disconnect "$mac"
                    notify "Bluetooth" "Disconnected $dev_name"
                    ;;
                *"Forget"*)
                    bluetoothctl remove "$mac"
                    notify "Bluetooth" "Removed $dev_name"
                    ;;
            esac
        else
            action_opt="󰂱  Connect to $dev_name\n󰂳  Forget / Unpair Device"
            act_chosen=$(echo -e "$action_opt" | wofi --dmenu -i -p "Action for $dev_name: ")
            case "$act_chosen" in
                *"Connect"*)
                    notify "Bluetooth" "Connecting to $dev_name..."
                    bluetoothctl pair "$mac" 2>/dev/null
                    bluetoothctl trust "$mac" 2>/dev/null
                    if bluetoothctl connect "$mac"; then
                        notify "Bluetooth" "Connected to $dev_name successfully!"
                    else
                        notify "Bluetooth" "Failed to connect to $dev_name"
                    fi
                    ;;
                *"Forget"*)
                    bluetoothctl remove "$mac"
                    notify "Bluetooth" "Removed $dev_name"
                    ;;
            esac
        fi
        ;;
esac
