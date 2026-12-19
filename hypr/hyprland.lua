-- Migrated from hyprland.conf; the original is preserved in hyprland.conf.bak.
-- Hyprland Lua API: https://wiki.hypr.land/configuring/core/

-- Monitors (the later HDMI-A-1 block in the original overrides its earlier rule).
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1.5, bitdepth = 10 })
hl.monitor({ output = "DP-6", mode = "preferred", position = "auto", scale = 1.75, bitdepth = 8 })
hl.monitor({ output = "DP-2", disabled = true })
hl.monitor({ output = "HDMI-A-3", mode = "1920x1080@60", position = "auto-right", scale = 1.0, bitdepth = 8, transform = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "3840x2160@240", position = "auto-left", scale = 1.5, bitdepth = 10 })

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XCURSOR_SIZE", "24")

-- Run only at startup, not on configuration reload.
hl.on("hyprland.start", function()
    hl.exec_cmd("cliphist & hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("ashell")
end)

hl.config({
    input = {
        kb_layout = "us,ua",
        kb_variant = "dvorak,winkeys",
        kb_model = "",
        kb_options = "grp:win_space_toggle",
        kb_rules = "",
        follow_mouse = 1,
        repeat_delay = 300,
        touchpad = { natural_scroll = true },
        sensitivity = -0.8,
    },
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 0,
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 10,
        inactive_opacity = 0.8,
        blur = { enabled = true, size = 4, passes = 4 },
        shadow = { enabled = true, range = 10 },
    },
    cursor = { no_hardware_cursors = true },
    animations = { enabled = true },
    dwindle = { preserve_split = true },
})

hl.curve("defaultBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.3, 1.0 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "defaultBezier", style = "slide" })

hl.workspace_rule({ workspace = "r[1-10]", monitor = "0" })

local mainMod = "SUPER"
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("alacritty"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("neovide"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd('rofi -show drun -font "Input Mono 8" -icon-theme "Papirus" -show-icons'))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("hyprlock"))

hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))
hl.bind(mainMod .. " + M", hl.dsp.exit())

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("~/.config/light/change_backlight.sh up 1"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("~/.config/light/change_backlight.sh down 1"))
hl.bind("XF86Mail", hl.dsp.exec_cmd("~/.config/alsa/switch_sound_output.sh 'Headphone'"))
hl.bind("XF86Search", hl.dsp.exec_cmd("~/.config/alsa/switch_sound_output.sh 'Speakers'"))

for key, direction in pairs({ h = "left", l = "right", k = "up", j = "down" }) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.swap({ direction = direction }))
end

for workspace = 1, 10 do
    local key = workspace % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = workspace, on_current_monitor = true }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace, follow = true }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Window rules (converted from the original windowrulev entries).
hl.window_rule({ match = { fullscreen = true }, border_color = "rgb(040303)" })
hl.window_rule({ match = { class = "floating" }, float = true })
hl.window_rule({ match = { class = "^(Spotify)$" }, workspace = "9 silent" })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, workspace = "6 silent" })
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.92 0.92" })
hl.window_rule({ match = { class = "^([Tt]hunar)$" }, opacity = "0.92 0.92" })

-- Common modals.
for _, title in ipairs({
    "^(Confirm to replace files)",
    "^(File Operation Progress)",
    "^(Extract archive)",
    "^(Compress)",
}) do
    hl.window_rule({ match = { title = title }, float = true })
end
