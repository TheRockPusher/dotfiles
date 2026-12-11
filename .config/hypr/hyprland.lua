-- Programs
local terminal = "kitty"
local fileManager = "thunar"
local menu = "fuzzel"
local lock = "hyprlock"
local browser = "zen-browser"
local mainMod = "SUPER"

-- Colors
local pink = "rgb(f5c2e7)"
local blue = "rgb(89b4fa)"
local base = "rgb(1e1e2e)"
local crust = "rgb(11111b)"

-- Monitors
hl.monitor({
    output = "DP-2",
    mode = "preferred",
    position = "0x0",
    scale = 1,
    vrr = 2,
})

hl.monitor({
    output = "HDMI-A-3",
    mode = "preferred",
    position = "2560x-650",
    scale = 1,
    transform = 3,
})

-- Startup applications
hl.on("hyprland.start", function()
    hl.exec_cmd("uwsm app -- waybar")
    hl.exec_cmd("uwsm app -- udiskie")
    hl.exec_cmd("uwsm app -- dunst")
    hl.exec_cmd("uwsm app -- hyprpaper")
    hl.exec_cmd("uwsm app -- protonvpn-app")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("thunar --daemon")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("xrandr --output DP-2 --primary")
end)

-- Look and feel
hl.config({
    cursor = {
        no_hardware_cursors = true,
    },
    general = {
        gaps_in = 3,
        gaps_out = 5,
        border_size = 2,
        col = {
            active_border = {
                colors = { blue, pink },
                angle = 45,
            },
            inactive_border = base,
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 10,
        active_opacity = 1,
        inactive_opacity = 1,
        fullscreen_opacity = 1,
        shadow = {
            enabled = true,
            range = 5,
            render_power = 3,
            color = crust,
        },
        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            ignore_opacity = true,
            vibrancy = 0.1696,
            xray = true,
        },
    },
    animations = {
        enabled = true,
    },
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
    input = {
        kb_layout = "us-custom",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0,
    },
})

-- Animation curves
hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.23, 1 }, { 0.32, 1 } },
})
hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { { 0.65, 0.05 }, { 0.36, 1 } },
})
hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})
hl.curve("almostLinear", {
    type = "bezier",
    points = { { 0.5, 0.5 }, { 0.75, 1 } },
})
hl.curve("quick", {
    type = "bezier",
    points = { { 0.15, 0 }, { 0.1, 1 } },
})

-- Animations
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Core actions
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("uwsm app -- " .. terminal))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("uwsm app -- " .. menu))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("uwsm app -- " .. fileManager))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | " .. menu .. " --dmenu --with-nth 2 | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd([=[dunstctl set-paused toggle && notify-send "Notifications" "$(dunstctl is-paused | grep -q true && echo Paused || echo Enabled)"]=]))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("uwsm app -- " .. browser))

-- Handy transcription
hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("pkill -USR2 -x handy"))

-- Window navigation
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Window swapping
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.swap({ direction = "down" }))

-- Power-user actions
hl.bind(mainMod .. " + D", hl.dsp.focus({ last = true }))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("uwsm app -- " .. lock))

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd([=[hyprshot -m output -o ~/Pictures/Screenshots && wl-copy < ~/Pictures/Screenshots/$(ls -t ~/Pictures/Screenshots | head -1)]=]))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd([=[hyprshot -m region -o ~/Pictures/Screenshots && wl-copy < ~/Pictures/Screenshots/$(ls -t ~/Pictures/Screenshots | head -1)]=]))
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd([=[hyprshot -m window -o ~/Pictures/Screenshots && wl-copy < ~/Pictures/Screenshots/$(ls -t ~/Pictures/Screenshots | head -1)]=]))

-- Utilities
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("bemoji -t"))
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd("~/.local/bin/wallpick"))

-- Mouse bindings
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Multimedia keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

-- Workspace rules
hl.workspace_rule({ workspace = "1", monitor = "DP-2", default = true })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-3", default = true })
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

-- Window rules
hl.window_rule({
    name = "volume-control-float",
    match = { title = "^(Volume Control)$" },
    float = true,
})
hl.window_rule({
    name = "volume-control-opacity",
    match = { title = "^(Volume Control)$" },
    opacity = "0.6 override",
})
hl.window_rule({
    name = "obsidian-focus-on-activate",
    match = { class = "obsidian" },
    focus_on_activate = true,
})
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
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
hl.window_rule({
    name = "picture-in-picture-float",
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
})
hl.window_rule({
    name = "picture-in-picture-pin",
    match = { title = "^(Picture-in-Picture)$" },
    pin = true,
})
hl.window_rule({
    name = "picture-in-picture-size",
    match = { title = "^(Picture-in-Picture)$" },
    size = "640 360",
})
hl.window_rule({
    name = "picture-in-picture-move",
    match = { title = "^(Picture-in-Picture)$" },
    move = "100%-660 100%-400",
})

-- Smart gaps
hl.window_rule({
    name = "smart-gaps-wtv1-border",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
})
hl.window_rule({
    name = "smart-gaps-wtv1-rounding",
    match = { float = false, workspace = "w[tv1]" },
    rounding = 0,
})
hl.window_rule({
    name = "smart-gaps-f1-border",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
})
hl.window_rule({
    name = "smart-gaps-f1-rounding",
    match = { float = false, workspace = "f[1]" },
    rounding = 0,
})

-- File dialogs
hl.window_rule({
    name = "common-file-dialogs",
    match = { title = "^(Open|Open File|Open Folder|Save As|Save File|Select Folder|Choose Files)$" },
    float = true,
})
hl.window_rule({
    name = "replace-and-operation-dialogs",
    match = { title = "^(Confirm to replace files|File Operation Progress)$" },
    float = true,
})
hl.window_rule({
    name = "copy-move-delete-dialogs",
    match = { title = "^(Copying|Moving|Deleting).*" },
    float = true,
})
