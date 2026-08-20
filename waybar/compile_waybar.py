import re
import json

colors = {
    "color_bg": "#1e1e2e",
    "color_primary": "#b4befe",
    "color_primary | lighten 10": "#c2cbfe",
    "color_selection_bg": "#585b70",
    "color_text": "#cdd6f4",
    "color_blue": "#89b4fa",
    "color_green": "#a6e3a1",
    "color_red": "#f38ba8",
    "color_yellow": "#f9e2af"
}

# Compile style.css
style_text = open('/home/Sakura/meowrch/home/.config/waybar/style.css.pawlette').read()
for k, v in colors.items():
    style_text = style_text.replace('{{' + k + '}}', v)
style_text = style_text.replace('font-size: 12px;', 'font-size: 20px;')

ws_style = """
#custom-l_end, #custom-r_end {
    background: transparent;
    padding: 0px;
    margin: 0px;
    border: none;
}
#workspaces {
    background: #181825;
    border-radius: 16px;
    margin: 4px 5px;
    padding: 0px 8px;
}
#workspaces button {
    box-shadow: none;
    text-shadow: none;
    padding: 0px 8px;
    border-radius: 11px;
    margin: 3px 0px;
    color: #cdd6f4;
    background: transparent;
    font-family: "JetBrainsMono Nerd Font";
    font-weight: bold;
    font-size: 20px;
    min-height: 12px;
}
#workspaces button.active {
    background: #b4befe;
    color: #1e1e2e;
    margin: 3px 4px;
    padding: 0px 12px;
    transition: all 0.4s cubic-bezier(.55,-0.68,.48,1.682);
}
#workspaces button:hover {
    background: alpha(#585b70, 0.4);
    color: #c2cbfe;
    transition: all 0.3s cubic-bezier(.55,-0.68,.48,1.682);
}
#custom-launcher {
    color: #89b4fa;
    background: #181825;
    border-radius: 16px;
    margin: 4px 4px 4px 6px;
    padding-left: 14px;
    padding-right: 14px;
    font-size: 26px;
}
#cpu, #memory, #custom-gpu {
    background: #181825;
    color: #cdd6f4;
    padding-left: 12px;
    padding-right: 12px;
    margin-top: 4px;
    margin-bottom: 4px;
    font-size: 20px;
}
#cpu {
    border-radius: 16px 0px 0px 16px;
}
#custom-gpu {
    border-radius: 0px 16px 16px 0px;
}
#clock {
    background: #181825;
    color: #cdd6f4;
    border-radius: 16px;
    margin: 4px 5px;
    padding: 0px 16px;
    font-size: 20px;
}
#group-system-levels {
    background: #181825;
    border-radius: 16px;
    margin: 4px 5px;
    padding: 0px 10px;
    font-size: 20px;
}
#group-control-panel {
    background: #181825;
    border-radius: 16px;
    margin: 4px 6px 4px 5px;
    padding: 0px 10px;
    font-size: 20px;
}
#custom-system-update,
#custom-do-not-disturb,
#custom-bluetooth,
#custom-networkmanager,
#custom-power {
    padding-left: 6px;
    padding-right: 6px;
    margin: 0px 1px;
}
#custom-power {
    color: #f38ba8;
}
"""
style_text += ws_style
open('/home/Sakura/.config/waybar/style.css', 'w').write(style_text)

# Compile config
config_raw = open('/home/Sakura/meowrch/home/.config/waybar/config.jsonc.pawlette').read()
for k, v in colors.items():
    config_raw = config_raw.replace('{{' + k + '}}', v)

text_no_comments = re.sub(r'//.*?\n', '\n', config_raw)
text_no_comments = re.sub(r'/\*.*?\*/', '', text_no_comments, flags=re.DOTALL)

data = json.loads(text_no_comments)
data["height"] = 60
data["clock"]["format"] = "{:%I:%M %p}"

# Native event-driven hyprland/workspaces
data["hyprland/workspaces"] = {
    "rotate": 0,
    "all-outputs": True,
    "active-only": False,
    "on-click": "activate",
    "format": "{icon}",
    "format-icons": {
        "1": "󰎤",
        "2": "󰎧",
        "3": "󰎪",
        "4": "󰎭",
        "5": "󰎱"
    },
    "persistent-workspaces": {
        "*": 5
    }
}

# Clean modules layout without active window title or media player blocks
data["modules-left"] = [
    "custom/launcher",
    "hyprland/workspaces"
]

data["modules-center"] = [
    "cpu",
    "memory",
    "custom/gpu"
]

data["modules-right"] = [
    "tray",
    "group/system-levels",
    "clock",
    "group/control-panel"
]

# Native high-performance C++ CPU & Memory modules
data["cpu"] = {
    "interval": 5,
    "format": "<span color=\"#b4befe\">󰍛 {usage}%</span>",
    "tooltip": False
}
data["memory"] = {
    "interval": 5,
    "format": "<span color=\"#f9e2af\">󰘚 {percentage}%</span>",
    "tooltip": False
}
data["custom/gpu"] = {
    "format": "<span color=\"#c2cbfe\">󰢮 Adreno 630</span>",
    "tooltip": False
}

# Set efficient intervals for hardware modules
if "custom/brightness" in data:
    data["custom/brightness"]["interval"] = 5
if "custom/volume" in data:
    data["custom/volume"]["interval"] = 5
if "custom/microphone" in data:
    data["custom/microphone"]["interval"] = 5
if "custom/battery" in data:
    data["custom/battery"]["interval"] = 10
if "custom/networkmanager" in data:
    data["custom/networkmanager"]["interval"] = 10
    data["custom/networkmanager"]["format"] = "{}"
if "custom/bluetooth" in data:
    data["custom/bluetooth"]["interval"] = 10
    data["custom/bluetooth"]["format"] = "<span color=\"#89b4fa\">󰂯</span>"
    data["custom/bluetooth"]["on-click"] = "sh /home/Sakura/bin/rofi-menus/bluetooth-manager.sh"

data["custom/power"]["format"] = "<span color=\"#f38ba8\"></span>"
data["custom/power"]["on-click"] = "bash /home/Sakura/.config/waybar/power_menu.sh"

data["custom/launcher"] = {
    "format": "󰣇",
    "tooltip": False,
    "on-click": "wofi --show drun"
}

open('/home/Sakura/.config/waybar/config', 'w').write(json.dumps(data, indent=4))
print("Waybar scaled up to 60px height without audio/window blocks compiled successfully!")
