---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "ghostty"
local fileManager = "luciole"
local menu = "noctalia msg panel-toggle launcher"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
end)

hl.on("workspace.created", function(ws)
    if ws.name == "9" and ws.is_empty then
        hl.exec_cmd("ghostty -e spotify_player")
    end
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- hl.env("QT_QPA_PLATFORM", "wayland;xcb")
-- hl.env("GDK_BACKEND", "wayland,ags,x11,*")
-- hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("HYPRSHOT_DIR", "screenshots/")

-- Noctalia wraps Terminal=true desktop entries and plugin runInTerminal calls
-- in $TERMINAL, falling back to a built-in search when it is unset.
hl.env("TERMINAL", terminal)

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in = 20,
        gaps_out = 40,
        no_focus_fallback = true,

        border_size = 0,

        -- col = {
        --     active_border   = "rgb(a9b665)",
        --     inactive_border = "rgb(665c54)",
        -- },

        resize_on_border = false,

        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 0,

        active_opacity = 0.99,
        inactive_opacity = 0.95,
    },

    dwindle = {
        preserve_split = true, -- You probably want this
    },

    misc = {
        force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,
        focus_on_activate = false,
        middle_click_paste = false,
    },

    -- cursor = {
    --     no_hardware_cursors = true,
    -- },
})

---------------------
---- KEYBINDINGS ----
---------------------

-- The Lua API matches modifier names exactly; only ALT/MOD1 (not LALT) is
-- recognised. The old .conf parser matched substrings, so "LALT" there was
-- always just plain ALT anyway -- this is the same binding, not a change.
local mainMod = "ALT"

-- keybind-cheatsheet reads these `description`s back out of `hyprctl binds -j`.
-- A bind without one is invisible there; add one whenever you add a bind.
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "terminal (" .. terminal .. ")" })
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "close window" })
hl.bind(mainMod .. " + M", hl.dsp.exit(), { description = "exit Hyprland" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { description = "file manager (" .. fileManager .. ")" })
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }), { description = "toggle window floating" })
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu), { description = "app launcher" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "pseudo-tile window (dwindle)" })
hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit"), { description = "toggle split direction (dwindle)" })
hl.bind("SUPER + L", hl.dsp.exec_cmd("noctalia msg session lock"), { description = "lock screen" })
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -z -m region"), { description = "screenshot a region" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("record-region-toggle"), { description = "screen-record a region (toggle)" })
hl.bind(mainMod .. " + X", hl.dsp.window.fullscreen(), { description = "fullscreen window" })
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"), { description = "control centre" })
hl.bind("SUPER + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"), { description = "clipboard history" })
hl.bind("SUPER + D", hl.dsp.exec_cmd("noctalia msg panel-toggle matt/taildrop:panel"), { description = "shared text buffer" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("taildrop-send --clipboard"), { description = "send clipboard via Taildrop" })
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher"), { description = "window switcher" })

-- Keybind cheatsheet (hold f/j + `/`, or + shift+`/` = "?"). kanata emits
-- ctrl+alt(+shift)+slash from the herdr layer; both open the floating sheet.
hl.bind("CTRL + ALT + slash", hl.dsp.exec_cmd("keybind-cheatsheet toggle"), { description = "this cheatsheet" })
hl.bind("CTRL + ALT + SHIFT + slash", hl.dsp.exec_cmd("keybind-cheatsheet toggle"), { description = "this cheatsheet" })

-- Sound
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +1%"), { locked = true, repeating = true, description = "volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -1%"), { locked = true, repeating = true, description = "volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true, repeating = true, description = "mute output" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true, repeating = true, description = "mute microphone" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, repeating = true, description = "play / pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, repeating = true, description = "next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, repeating = true, description = "previous track" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true, description = "brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true, description = "brightness down" })

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }), { description = "focus window left" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }), { description = "focus window right" })
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }), { description = "focus window up" })
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }), { description = "focus window down" })

hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "l" }), { description = "focus window left" })
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "r" }), { description = "focus window right" })
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "u" }), { description = "focus window up" })
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "d" }), { description = "focus window down" })

hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "l" }), { description = "move window left" })
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "r" }), { description = "move window right" })
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "u" }), { description = "move window up" })
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "d" }), { description = "move window down" })

hl.bind(mainMod .. " + a", hl.dsp.workspace.move({ monitor = "+1" }), { description = "workspace to next monitor" })
hl.bind(mainMod .. " + f", hl.dsp.workspace.move({ monitor = "-1" }), { description = "workspace to previous monitor" })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "focus workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }), { description = "window to workspace " .. i })
end
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }), { description = "window to workspace 10" })

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "toggle scratchpad workspace" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "window to scratchpad workspace" })

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "focus next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "focus previous workspace" })

-- Move/resize windows with mainMod + LMB/RMB and dragging.
-- No opts flags: `window.drag`/`window.resize` are already bindm-equivalent --
-- they enter the mouse-bind mode on press and set releasePending so the release
-- ends the grab. Do NOT pass `drag = true`: that flag means "only fire on
-- release, and only if the pointer moved past drag_threshold", so the grab
-- would start on mouse-up and need a second click to drop. (`mouse = true`, as
-- in the upstream sample config, is not read by the Lua bind parser at all.)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { description = "drag window (LMB)" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { description = "resize window (RMB)" })

-- Lid switch handling
hl.bind("switch:on:Lid Switch", hl.dsp.dpms({ action = "off" }), { locked = true, description = "lid closed: displays off" })
hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on" }), { locked = true, description = "lid opened: displays on" })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Volume Control / Pavucontrol
hl.window_rule({
    match = { class = "org.pulseaudio.pavucontrol" },
    float = true,
    size = { 600, 527 },
    move = { "monitor_w-window_w-40", 75 },
})

-- Luciole
hl.window_rule({
    match = { class = "dev.noctalia.luciole" },
    float = true,
    size = { 1100, 700 },
    move = { "monitor_w-window_w-100", "monitor_h-window_w-100" },
})

-- Network Editor
hl.window_rule({
    match = { class = "nm-connection-editor" },
    float = true,
    size = { 600, 700 },
    move = { "monitor_w-window_w-40", 75 },
})

-- Overskride (Bluetooth)
hl.window_rule({
    match = { class = "io.github.kaii_lb.Overskride" },
    float = true,
    size = { 1000, 1200 },
    move = { "monitor_w-window_w-40", 75 },
})

-- Btop
hl.window_rule({
    match = { class = "ghostty-btop" },
    float = true,
    size = { 1000, 800 },
})

-- Keybind cheatsheet
hl.window_rule({
    match = { class = "cheatsheet" },
    float = true,
    size = { 900, 950 },
    center = true,
})

-- GCS
hl.window_rule({
    match = { class = "GCS" },
    float = false,
})
hl.window_rule({
    match = { class = "GLFW-Application" },
    float = true,
    size = { 600, 1000 },
})

-- Sound desk: the strip tiles under the window it opens beside, 214 px high.
-- Tiled windows ignore size rules, and an exact resize of a bottom window
-- sizes the one above it, so this sets the split ratio instead.
local DESK_H = 214
local GAP = 20 -- general.gaps_in
hl.on("window.open", function(w)
    if w.class ~= "sound-desk" or w.title ~= "Sound desk" or w.floating then return end
    local sel = "address:" .. w.address
    hl.dispatch(hl.dsp.focus({ window = sel }))
    w = hl.get_window(sel)
    if w.size.y > w.size.x then
        hl.dispatch(hl.dsp.layout("togglesplit"))
        w = hl.get_window(sel)
    end
    for _, o in ipairs(hl.get_windows({ workspace = w.workspace.name })) do
        if not o.floating and o.at.x == w.at.x and o.at.y == w.at.y + w.size.y + 2 * GAP then
            hl.dispatch(hl.dsp.layout("swapsplit"))
            w = hl.get_window(sel)
            break
        end
    end
    -- The split opens at 50/50, and the ratio sizes the top window out of 2.
    local node = 2 * w.size.y + 2 * GAP
    hl.dispatch(hl.dsp.layout(string.format("splitratio %.4f exact", 2 * (1 - (DESK_H + GAP) / node))))
end)
hl.window_rule({
    match = { class = "sound-desk", title = "Library" },
    float = true,
    size = { 1000, 640 },
    center = true,
})

-- TUI Combat Tracker
hl.window_rule({
    match = { class = "gurps-combat-tracker", title = "Import.*" },
    float = true,
})

-- JMeter and DataGrip popup windows
hl.window_rule({
    match = { class = "Apache JMeter", title = "win.*" },
    float = true,
    no_focus = true,
})
hl.window_rule({
    match = { class = "jetbrains-datagrip", title = "win.*" },
    float = true,
    no_focus = true,
})

-- Zathura PDF viewer
hl.window_rule({
    match = { class = "org.pwmt.zathura" },
    float = true,
    size = { 1000, 1100 },
    center = true,
})

-- MapleStory binds Alt (jump) with arrows and numbers, which collide with
-- mainMod; swap to SUPER while it has focus. Any bind here restores mainMod.
hl.define_submap("game", "reset", function()
    for i = 1, 9 do
        hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = i }), { description = "focus workspace " .. i .. " (in game)" })
    end
    hl.bind("SUPER + ESCAPE", hl.dsp.submap("reset"), { description = "restore binds (in game)" })
end)
hl.on("window.active", function(w)
    local game = w ~= nil and w.class == "maplestory.exe"
    if game ~= (hl.get_current_submap() == "game") then
        hl.dispatch(hl.dsp.submap(game and "game" or "reset"))
    end
end)

-- YouTube in Zen Browser - full opacity
hl.window_rule({
    match = { title = ".*(YouTube).*(Zen).*" },
    opacity = "1 override",
})

-- hyprshot -z freezes the screen with a hyprpicker layer
hl.layer_rule({
    match = { namespace = "^hyprpicker$" },
    no_anim = true,
})

-- -----------------------------------------------------
-- ▄▀█ █▄░█ █ █▀▄▀█ ▄▀█ ▀█▀ █ █▀█ █▄░█
-- █▀█ █░▀█ █ █░▀░█ █▀█ ░█░ █ █▄█ █░▀█
--
-- name "Optimized"
-- -----------------------------------------------------

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("wind", { type = "bezier", points = { { 0.05, 0.85 }, { 0.03, 0.97 } } })
hl.curve("winIn", { type = "bezier", points = { { 0.07, 0.88 }, { 0.04, 0.99 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.20, -0.15 }, { 0, 1 } } })
hl.curve("liner", { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })
hl.curve("md3_standard", { type = "bezier", points = { { 0.12, 0 }, { 0, 1 } } })
hl.curve("md3_decel", { type = "bezier", points = { { 0.05, 0.80 }, { 0.10, 0.97 } } })
hl.curve("md3_accel", { type = "bezier", points = { { 0.20, 0 }, { 0.80, 0.08 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.85 }, { 0.07, 1.04 } } })
hl.curve("crazyshot", { type = "bezier", points = { { 0.1, 1.22 }, { 0.68, 0.98 } } })
hl.curve("hyprnostretch", { type = "bezier", points = { { 0.05, 0.82 }, { 0.03, 0.94 } } })
hl.curve("menu_decel", { type = "bezier", points = { { 0.05, 0.82 }, { 0, 1 } } })
hl.curve("menu_accel", { type = "bezier", points = { { 0.20, 0 }, { 0.82, 0.10 } } })
hl.curve("easeInOutCirc", { type = "bezier", points = { { 0.75, 0 }, { 0.15, 1 } } })
hl.curve("easeOutCirc", { type = "bezier", points = { { 0, 0.48 }, { 0.38, 1 } } })
hl.curve("easeOutExpo", { type = "bezier", points = { { 0.10, 0.94 }, { 0.23, 0.98 } } })
hl.curve("softAcDecel", { type = "bezier", points = { { 0.20, 0.20 }, { 0.15, 1 } } })
hl.curve("md2", { type = "bezier", points = { { 0.30, 0 }, { 0.15, 1 } } })

hl.curve("OutBack", { type = "bezier", points = { { 0.28, 1.40 }, { 0.58, 1 } } })
hl.curve("easeInOutCirc", { type = "bezier", points = { { 0.78, 0 }, { 0.15, 1 } } })

hl.animation({ leaf = "border", enabled = true, speed = 1.6, bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 82, bezier = "liner", style = "loop" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.2, bezier = "winIn", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.8, bezier = "easeOutCirc" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.0, bezier = "wind", style = "slide" })
hl.animation({ leaf = "fade", enabled = true, speed = 1.8, bezier = "md3_decel" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 1.8, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "menu_accel" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.6, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.8, bezier = "menu_accel" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.0, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2.3, bezier = "md3_decel", style = "slidefadevert 15%" })
