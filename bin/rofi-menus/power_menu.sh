#!/usr/bin/env bash

# Power menu script using wofi
echo "Power menu clicked at $(date)" >> /home/Sakura/power_click.log
op=$(echo -e " Shutdown\n Reboot\n Logout" | wofi -i --dmenu -j --width 500 --height 110 -L 1 --columns 3 -s /home/Sakura/.config/wofi/power_style.css)

echo "Selected option: '$op'" >> /home/Sakura/power_click.log

case $op in
    *Shutdown)
        echo "Executing Shutdown..." >> /home/Sakura/power_click.log
        echo "8888" | sudo -S systemctl poweroff >> /home/Sakura/power_click.log 2>&1
        ;;
    *Reboot)
        echo "Executing Reboot..." >> /home/Sakura/power_click.log
        echo "8888" | sudo -S systemctl reboot >> /home/Sakura/power_click.log 2>&1
        ;;
    *Logout)
        echo "Executing Logout..." >> /home/Sakura/power_click.log
        hyprctl dispatch exit >> /home/Sakura/power_click.log 2>&1
        ;;
    *)
        echo "No match found for: '$op'" >> /home/Sakura/power_click.log
        ;;
esac
