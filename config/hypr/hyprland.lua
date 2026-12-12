----------------
--- MONITORS ---
----------------

-- https://wiki.hypr.land/configuring/core/monitors/
-- Rule of thumb: USB-C (DisplayPort alt mode, shows up as DP-*) extends above the
-- laptop, HDMI (HDMI-A-*) mirrors the laptop panel.
-- USB-C: two external 2560x1440 monitors, side by side
hl.monitor({ output = "DP-9", mode = "2560x1440@60", position = "0x0",    scale = 1 })
hl.monitor({ output = "DP-8", mode = "2560x1440@60", position = "2560x0", scale = 1 })
hl.monitor({ output = "DP-2", mode = "3440x1440@60", position = "850x0",  scale = 1 })

-- Laptop panel, centered below the two externals
local laptop_panel = { output = "eDP-1", mode = "2944x1840@60", position = "1088x1440", scale = 1 }
hl.monitor(laptop_panel)

-- HDMI: mirror the laptop panel
for i = 1, 3 do
    hl.monitor({ output = "HDMI-A-" .. i, mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })
end

-- Fallback for any other monitor that gets plugged in
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

-----------------
--- PROGRAMS ---
-----------------

local terminal    = "ghostty"
local fileManager = "dolphin"
local menu        = "hyprlauncher"
local browser     = "zen-browser"

---------------
--- AUTOSTART ---
---------------

hl.on("hyprland.start", function()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar & hyprpaper")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
    hl.exec_cmd("systemctl --user start pipewire pipewire-pulse wireplumber")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("mako")
end)

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

-- https://wiki.hypr.land/configuring/core/environment-variables/
hl.env("XCURSOR_SIZE", "15")
hl.env("HYPRCURSOR_SIZE", "15")
hl.env("MOZ_ENABLE_WAYLAND", "1")

---------------------
--- LOOK AND FEEL ---
---------------------

-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        resize_on_border = true,
        extend_border_grab_area = 5,
    },
    decoration = {
        inactive_opacity = 0.8,
        rounding = 1,
        rounding_power = 1,
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    animations = {
        enabled = false,
    },
    dwindle = {
        preserve_split = true,
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
    input = {
        kb_layout = "dk",
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- https://wiki.hypr.land/configuring/core/binds/gestures/
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-----------------
--- KEYBINDS ---
-----------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exit())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Resize submap
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    hl.bind("right", hl.dsp.window.resize({ x = 100,  y = 0,    relative = true }), { repeating = true })
    hl.bind("left",  hl.dsp.window.resize({ x = -100, y = 0,    relative = true }), { repeating = true })
    hl.bind("down",  hl.dsp.window.resize({ x = 0,    y = 100,  relative = true }), { repeating = true })
    hl.bind("up",    hl.dsp.window.resize({ x = 0,    y = -100, relative = true }), { repeating = true })
    hl.bind("escape", hl.dsp.submap("reset"))
    hl.bind("return", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.swap({ direction = "down" }))

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),      { repeating = true, locked = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { repeating = true, locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { repeating = true, locked = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Screenshot
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

-- Reload Hyprland on F11
hl.bind("XF86Launch1", hl.dsp.reload_config(), { locked = true })

-- Lid controls: find your switch name with `hyprctl devices`
local lid_switch = "Lid Switch"
hl.bind("switch:on:" .. lid_switch,  function()
    hl.monitor({ output = "eDP-1", disabled = true })
end, { locked = true })
hl.bind("switch:off:" .. lid_switch, function()
    hl.monitor(laptop_panel)
end, { locked = true })

------------------------------
--- WINDOWS AND WORKSPACES ---
------------------------------

-- https://wiki.hypr.land/configuring/core/rules/window-rules/

-- Ignore maximize requests from all apps
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
})
