#!/usr/bin/env bash
active_ws=$(hyprctl activeworkspace | grep 'workspace ID' | sed -E 's/.*workspace ID ([0-9]+).*/\1/')
ws_num=$1
active_icon=$2
inactive_icon="󰊠"

if [ "$active_ws" -eq "$ws_num" ]; then
    echo "{\"text\": \"$active_icon\", \"class\": \"active\"}"
else
    echo "{\"text\": \"$inactive_icon\", \"class\": \"inactive\"}"
fi
