local terminal = "ghostty"
local fileManager = "luciole"
local menu = "noctalia msg panel-toggle launcher"

hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
end)

hl.on("workspace.created", function(ws)
    if ws.name == "9" and ws.is_empty then
        hl.exec_cmd("ghostty -e spotify_player")
    end
end)

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("TERMINAL", terminal)

hl.config({
    general = {
        gaps_in = 20,
        gaps_out = 40,
        no_focus_fallback = true,

        border_size = 0,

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
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        focus_on_activate = false,
        middle_click_paste = false,
    },

})

local mainMod = "ALT"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "terminal (" .. terminal .. ")" })
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "close window" })
hl.bind(mainMod .. " + M", hl.dsp.exit(), { description = "exit Hyprland" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { description = "file manager (" .. fileManager .. ")" })
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }), { description = "toggle window floating" })
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu), { description = "app launcher" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "pseudo-tile window (dwindle)" })
hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit"), { description = "toggle split direction (dwindle)" })
hl.bind("SUPER + L", hl.dsp.exec_cmd("noctalia msg session lock"), { description = "lock screen" })
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "screenshot a region" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("noctalia msg plugin noctalia/screen_recorder:service all toggle"), { description = "screen-record a region (toggle)" })
hl.bind(mainMod .. " + X", hl.dsp.window.fullscreen(), { description = "fullscreen window" })
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"), { description = "control centre" })
hl.bind("SUPER + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"), { description = "clipboard history" })
hl.bind("SUPER + D", hl.dsp.exec_cmd("noctalia msg panel-toggle matt/taildrop:panel"), { description = "shared text buffer" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("taildrop-send --clipboard"), { description = "send clipboard via Taildrop" })
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher"), { description = "window switcher" })

hl.bind("CTRL + ALT + slash", hl.dsp.exec_cmd("keybind-cheatsheet toggle"), { description = "this cheatsheet" })
hl.bind("CTRL + ALT + SHIFT + slash", hl.dsp.exec_cmd("keybind-cheatsheet toggle"), { description = "this cheatsheet" })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +1%"), { locked = true, repeating = true, description = "volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -1%"), { locked = true, repeating = true, description = "volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true, repeating = true, description = "mute output" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true, repeating = true, description = "mute microphone" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, repeating = true, description = "play / pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, repeating = true, description = "next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, repeating = true, description = "previous track" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true, description = "brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true, description = "brightness down" })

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

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "focus workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }), { description = "window to workspace " .. i })
end
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }), { description = "window to workspace 10" })

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "toggle scratchpad workspace" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "window to scratchpad workspace" })

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "focus next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "focus previous workspace" })

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { description = "drag window (LMB)" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { description = "resize window (RMB)" })

hl.bind("switch:on:Lid Switch", hl.dsp.dpms({ action = "off" }), { locked = true, description = "lid closed: displays off" })
hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on" }), { locked = true, description = "lid opened: displays on" })

hl.window_rule({
    match = { class = "org.pulseaudio.pavucontrol" },
    float = true,
    size = { 600, 527 },
    move = { "monitor_w-window_w-40", 75 },
})

for _, ns in ipairs({ "noctalia-screenshot-region", "noctalia-annotate", "noctalia-color-picker" }) do
    hl.layer_rule({
        match = { namespace = "^" .. ns .. "$" },
        no_anim = true,
    })
end

hl.window_rule({
    match = { class = "dev.noctalia.luciole" },
    float = true,
    size = { 1100, 700 },
    move = { "monitor_w-window_w-100", "monitor_h-window_w-100" },
})

hl.window_rule({
    match = { class = "nm-connection-editor" },
    float = true,
    size = { 600, 700 },
    move = { "monitor_w-window_w-40", 75 },
})

hl.window_rule({
    match = { class = "io.github.kaii_lb.Overskride" },
    float = true,
    size = { 1000, 1200 },
    move = { "monitor_w-window_w-40", 75 },
})

hl.window_rule({
    match = { class = "ghostty-btop" },
    float = true,
    size = { 1000, 800 },
})

hl.window_rule({
    match = { class = "cheatsheet" },
    float = true,
    size = { 900, 950 },
    center = true,
})

hl.window_rule({
    match = { class = "GCS" },
    float = false,
})
hl.window_rule({
    match = { class = "GLFW-Application" },
    float = true,
    size = { 600, 1000 },
})

local DESK_H = 214
local GAP = 20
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
    local node = 2 * w.size.y + 2 * GAP
    hl.dispatch(hl.dsp.layout(string.format("splitratio %.4f exact", 2 * (1 - (DESK_H + GAP) / node))))
end)
hl.window_rule({
    match = { class = "sound-desk", title = "Library" },
    float = true,
    size = { 1000, 640 },
    center = true,
})

hl.window_rule({
    match = { class = "gurps-combat-tracker", title = "Import.*" },
    float = true,
})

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

hl.window_rule({
    match = { class = "org.pwmt.zathura" },
    float = true,
    size = { 1000, 1100 },
    center = true,
})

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

hl.window_rule({
    match = { title = ".*(YouTube).*(Zen).*" },
    opacity = "1 override",
})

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
