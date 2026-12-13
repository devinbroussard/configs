
-- Hyprland Lua config
-- Converted 1:1 from hyprland.conf (hyprlang) to the new Lua config
-- introduced in Hyprland 0.55. See https://wiki.hypr.land/Configuring/Start/
 
---------------------
---- MY PROGRAMS ----
---------------------
 
local mainMod     = "SUPER"
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "hyprlauncher"
local browser     = "firefox-developer-edition"
local editor      = "code"
local notes       = "obsidian"
local volumeControl = "pavucontrol"
 
-- ## original keybinds
-- hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
-- hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"))
-- hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
-- hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
 
-------------------
---- AUTOSTART ----
-------------------
 
hl.on("hyprland.start", function()
    -- essential
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("/usr/bin/dunst")
 
    -- additional autostart entries
    hl.exec_cmd("waybar")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img ~/.config/custom-assets/backgrounds/frieren_darker.png --transition-fps 255 --transition-type outer --transition-duration 0.8")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprsunset")
    hl.exec_cmd("signal-desktop --password-store=kwallet6 --start-in-tray")
end)
 
-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
 
-- QT
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
 
-- Toolkit Backend Variables
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
 
-- XDG Specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")       -- unchanged
hl.env("QT_QPA_PLATFORMTHEME", "kde")
-- hl.env("QT_STYLE_OVERRIDE", "kvantum")      -- Kvantum is uninstalled, so remove or comment this out
 
-----------------------
---- LOOK AND FEEL ----
-----------------------
 
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 2,
        col = {
            active_border = {
                colors = { "rgb(8aadf4)", "rgb(24273A)", "rgb(24273A)", "rgb(8aadf4)" },
                angle = 45,
            },
            inactive_border = {
                colors = { "rgb(24273A)", "rgb(24273A)", "rgb(24273A)", "rgb(27273A)" },
                angle = 45,
            },
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },
})
 
hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,
	accel_profile = "flat",
        touchpad = {
            natural_scroll = true,
        },
    },
})
 
------------------
---- MONITORS ----
------------------
hl.monitor({
    output   = "HDMI-A-1",   -- secondary, 125%, on the left
    mode     = "2560x1440@120",
    position = "0x0",
    scale    = 1.25,
})

hl.monitor({
    output   = "DP-2",       -- main, on the right
    mode     = "2560x1440@120",
    position = "auto-right",
    scale    = 1,
})

-- Make Electron apps (VS Code, Obsidian, Discord...) run natively on Wayland
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
 
-- Stop Hyprland from stretching the X11 apps that are left
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Ignore maximize requests from apps (from Hyprland's default config)
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
 
-- hl.gesture({
--     fingers = 3,
--     direction = "horizontal",
--     action = "workspace",
-- })
 
---------------------
---- KEYBINDINGS ----
---------------------
 
-- $menu override (tofi drun)
menu = "tofi-drun -c ~/.config/tofi/configA --drun-launch=true"
 
local colorPicker = "hyprpicker"
-- Also copies to clipboard
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(colorPicker .. " | wl-copy"))
 
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(volumeControl))
-- closes hyprland and goes back to initial terminal
--hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
 
-- SUPER + left/right are used by the workspace carousel below (old binds kept there, commented out)
-- hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
-- hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))
 
-- SUPER + TAB / SUPER + SHIFT + TAB: cycle focus through windows on this workspace
hl.bind(mainMod .. " + Tab",         hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.window.cycle_next({ next = false }))
 
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))
 
-- ## previous workspace settings (uncomment these and delete the
-- ## DUAL MONITOR WORKSPACES section below to go back)
-- hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
-- hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
--
-- -- Switch workspaces with mainMod + [0-9]
-- -- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- for i = 1, 10 do
--     local key = i % 10 -- 10 maps to key 0
--     hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
--     hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
-- end
 
---------------------------------
---- DUAL MONITOR WORKSPACES ----
---------------------------------
-- Workspace 1 lives on the main monitor (DP-2).
-- Workspaces 2-9 are a "carousel" on the secondary monitor (HDMI-A-1).
local primary   = "DP-2"
local secondary = "HDMI-A-1"
 
local carouselFirst = 2
local carouselLast  = 9
local carousel      = carouselFirst -- workspace currently shown on the secondary monitor
 
hl.workspace_rule({ workspace = "1", monitor = primary, default = true })
for i = carouselFirst, carouselLast do
    hl.workspace_rule({ workspace = tostring(i), monitor = secondary, default = (i == carouselFirst) })
end
 
-- Show a carousel workspace on the secondary monitor and focus it.
-- on_current_monitor pulls it back onto the secondary monitor even after a swap.
local function showCarousel(ws)
    carousel = ws
    hl.dispatch(hl.dsp.focus({ monitor = secondary }))
    hl.dispatch(hl.dsp.focus({ workspace = ws, on_current_monitor = true }))
end
 
local function cycleCarousel(step)
    local count = carouselLast - carouselFirst + 1
    local nextWs = (carousel - carouselFirst + step) % count + carouselFirst
    showCarousel(nextWs)
end
 
-- SUPER + 1 / 2: focus main / secondary monitor
--hl.bind(mainMod .. " + 1", hl.dsp.focus({ monitor = primary }))
--hl.bind(mainMod .. " + 2", hl.dsp.focus({ monitor = secondary }))
--
---- SUPER + 1: focus main monitor and pull workspace 1 back onto it if it wandered off
hl.bind(mainMod .. " + 1", function()
    hl.dispatch(hl.dsp.focus({ monitor = primary }))
    hl.dispatch(hl.dsp.focus({ workspace = 1, on_current_monitor = true }))
end)
-- SUPER + 2: focus secondary monitor and make sure it's showing the carousel
hl.bind(mainMod .. " + 2", function() showCarousel(carousel) end)
 
-- SUPER + SHIFT + 1 / 2: send active window to main / secondary monitor
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ monitor = primary }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ monitor = secondary }))
 
-- SUPER + left / right: cycle workspaces 2-9 on the secondary monitor (wraps around)
hl.bind(mainMod .. " + left",  function() cycleCarousel(-1) end)
hl.bind(mainMod .. " + right", function() cycleCarousel(1) end)
 
-- SUPER + ALT + left / right: carry the active window to the prev/next carousel workspace
local function carryWindow(step)
    local count = carouselLast - carouselFirst + 1
    local nextWs = (carousel - carouselFirst + step) % count + carouselFirst
    hl.dispatch(hl.dsp.window.move({ workspace = nextWs }))
    showCarousel(nextWs)
end
 
hl.bind(mainMod .. " + ALT + left",  function() carryWindow(-1) end)
hl.bind(mainMod .. " + ALT + right", function() carryWindow(1) end)
 
-- SUPER + S: swap what's on the two monitors (press again to swap back)
--hl.bind(mainMod .. " + S", hl.dsp.workspace.swap_monitors({ monitor1 = primary, monitor2 = secondary }))
---- SUPER + S: swap the windows between workspace 1 and the current carousel workspace
-- (workspaces stay on their monitors, only the contents trade places)
local function windowSelector(w)
    local addr = tostring(w.address)
    if not addr:match("^0x") then addr = "0x" .. addr end
    return "address:" .. addr
end

local function swapContents()
    -- grab both lists first so we don't move windows twice
    local mainWindows     = hl.get_workspace_windows("1") or {}
    local carouselWindows = hl.get_workspace_windows(tostring(carousel)) or {}

    for _, w in ipairs(mainWindows) do
        hl.dispatch(hl.dsp.window.move({ window = windowSelector(w), workspace = carousel, follow = false }))
    end
    for _, w in ipairs(carouselWindows) do
        hl.dispatch(hl.dsp.window.move({ window = windowSelector(w), workspace = 1, follow = false }))
    end
end

hl.bind(mainMod .. " + S", swapContents)
-- old version: swapped the workspaces themselves between monitors
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.swap_monitors({ monitor1 = primary, monitor2 = secondary }))
 
-- (SUPER + 3-9 and SUPER + SHIFT + 3-9 disabled, use SUPER + left/right and
-- SUPER + ALT + left/right instead)
-- SUPER + 3-9: jump straight to a carousel workspace on the secondary monitor
-- SUPER + SHIFT + 3-9: send active window to that carousel workspace
-- for i = 3, carouselLast do
--     hl.bind(mainMod .. " + " .. i, function() showCarousel(i) end)
--     hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
-- end
 
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { mouse = true })
 
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 30,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.resize({ x = -30, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })

-------------------------------------------
---- A / D DUPLICATES OF LEFT / RIGHT ----
-------------------------------------------

-- SUPER + A / D: cycle workspaces 2-9 on the secondary monitor (same as SUPER + left/right)
hl.bind(mainMod .. " + A", function() cycleCarousel(-1) end)
hl.bind(mainMod .. " + D", function() cycleCarousel(1) end)

-- SUPER + ALT + A / D: carry the active window to the prev/next carousel workspace
hl.bind(mainMod .. " + ALT + A", function() carryWindow(-1) end)
hl.bind(mainMod .. " + ALT + D", function() carryWindow(1) end)

-- SUPER + SHIFT + A / D: move the active window left/right
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({ direction = "right" }))

-- SUPER + CTRL + A / D: shrink/grow the active window's width
hl.bind(mainMod .. " + CTRL + A", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + D", hl.dsp.window.resize({ x = 30,  y = 0, relative = true }), { repeating = true })


 
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
 
hl.bind("CTRL + Escape", hl.dsp.exec_cmd("killall waybar || waybar"))
 

--hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(menu))
 
hl.bind("SUPER + V", hl.dsp.exec_cmd("cliphist list | tofi -c ~/.config/tofi/configV | cliphist decode | wl-copy"))
 
-- hl.bind("SUPER + N", hl.dsp.exec_cmd("awww img ~/.config/custom-assets/backgrounds/wallhaven-o5zrj7_darker.png --transition-fps 255 --transition-type outer --transition-duration 0.8")) -- Change wallpaper
 
hl.bind("SUPER + ESCAPE", hl.dsp.exec_cmd("wlogout"))
 
-- add --cursor flag to include cursor also, --freeze flag to freeze before selection
 
-- Entire screen + clipboard copy
hl.bind("Print", hl.dsp.exec_cmd("grimblast --notify copysave screen"))
 
-- current Active window only + clipboard copy
hl.bind("SUPER + Print", hl.dsp.exec_cmd("grimblast --notify copysave active"))
 
-- Select area to take screenshot
hl.bind("SUPER + ALT + Print",   hl.dsp.exec_cmd("grimblast --notify copysave area"))
hl.bind("SUPER + ALT + Sys_Req", hl.dsp.exec_cmd("grimblast --notify copysave area")) 

-- Volume and Media Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pamixer --default-source -m"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
 
-- Screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))
 
