-- Hyprland Lua Configuration for OnePlus 6T (Kupfer Linux)
-- Optimized for Hyprland 0.55+ with Lua configuration format.

------------------
---- MONITORS ----
------------------

hl.monitor({
    output    = "DSI-1",
    mode      = "preferred",
    position  = "auto",
    scale     = 1,
    transform = 1,
})

---------------------
---- AUTO START ----
---------------------

hl.exec_cmd("wvkbd-deskintl -H 350 --hidden &")
hl.exec_cmd("awww-daemon &")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("AQ_NO_ATOMIC", "1")
hl.env("AQ_DRM_DEVICES", "/dev/dri/card0")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("GDK_BACKEND", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,
        touchdevice = {
            transform = 1,
        },
    },
})

-- Touchscreen swipe gestures for workspaces
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 8,
        border_size = 3,
        col = {
            active_border   = { colors = {"rgba(b4befeff)", "rgba(697dfdff)"}, angle = 45 },
            inactive_border = "rgba(45475aff)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },
    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
        },
        shadow = {
            enabled = true,
            range = 8,
            render_power = 3,
            color = 0x66000000,
        },
    },
})

--------------------
---- ANIMATIONS ----
--------------------

hl.curve("wind",   { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("winIn",  { type = "bezier", points = { { 0.1, 1.1 }, { 0.1, 1.1 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3 }, { 0, 1 } } })
hl.curve("liner",  { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })

hl.animation({ leaf = "windows",     enabled = true,  speed = 6,    bezier = "wind",   style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true,  speed = 6,    bezier = "winIn",  style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true,  speed = 5,    bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true,  speed = 5,    bezier = "wind",   style = "slide" })
hl.animation({ leaf = "border",      enabled = true,  speed = 1,    bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true,  speed = 30,   bezier = "liner",  style = "loop" })
hl.animation({ leaf = "fade",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true,  speed = 5,    bezier = "wind" })

----------------
---- DWINDLE ---
----------------

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("mako &")
    hl.exec_cmd("waybar &")
    hl.exec_cmd("awww-daemon &")
    hl.exec_cmd("sleep 0.5 && awww img ~/.config/hypr/wallpaper.jpg")
end)

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Actions
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("foot"))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("sh /home/Sakura/bin/change-wallpaper.sh"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Focus Movement
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces Navigation (1-5)
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = 5 }))

hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))

-- Cycle Workspace Keybindings (Next / Previous)
hl.bind("SUPER + Tab",        hl.dsp.exec_cmd("hyprctl dispatch workspace e+1"))
hl.bind("SUPER + SHIFT + Tab", hl.dsp.exec_cmd("hyprctl dispatch workspace e-1"))
hl.bind("SUPER + CTRL + right",hl.dsp.exec_cmd("hyprctl dispatch workspace e+1"))
hl.bind("SUPER + CTRL + left", hl.dsp.exec_cmd("hyprctl dispatch workspace e-1"))

-- Multimedia / OnePlus 6T Keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl set 5%+"),                          { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl set 5%-"),                          { locked = true, repeating = true })
hl.bind("XF86PowerOff",         hl.dsp.exec_cmd("pkill -SIGUSR2 wvkbd-deskintl || wvkbd-deskintl -H 350 --hidden"),{ locked = true })

----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "float-wofi",
    match = { class = "wofi" },
    float = true,
    pin   = true,
    opacity = 0.85,
})

hl.layer_rule({
    match = "wvkbd-deskintl",
    order = 99999,
})
