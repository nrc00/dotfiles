-- Hyprland config (Lua) — everything in this single file.
-- Reload with: hyprctl reload
--
-- Sections:
--   constants · monitors · environment · permissions · look & feel
--   animations · layouts · input · helpers · keybindings · window rules
--   optional examples

----------------------------------------------------------------------
-- CONSTANTS
----------------------------------------------------------------------

local terminal = "ghostty"
local fileManager = "dolphin"
local browser = "firefox-developer-edition"
local mainMod = "SUPER"
local ipc = "noctalia msg " -- prefix for Noctalia commands

----------------------------------------------------------------------
-- MONITORS
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/monitors/

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@100",
    position = "auto",
    scale = "auto",
})

----------------------------------------------------------------------
-- ENVIRONMENT
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Vimix-cursors")
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XDG_MENU_PREFIX", "plasma-")

-- Autostart: Noctalia is launched by the uwsm systemd user service.
-- To start something here:
-- hl.on("hyprland.start", function() hl.exec_cmd("nm-applet") end)

----------------------------------------------------------------------
-- PERMISSIONS
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Permission changes need a full Hyprland restart, not just a reload.

hl.config({
    ecosystem = {
        enforce_permissions = true,
    },
})

hl.permission("^/usr/bin/noctalia$", "screencopy", "allow")
hl.permission("dev.noctalia.Noctalia", "screencopy", "allow")
hl.permission("hl-virtual-keyboard-noctalia", "keyboard", "allow")

----------------------------------------------------------------------
-- LOOK & FEEL
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/config-options/

hl.config({
    general = {
        layout = "scrolling",
        gaps_in = 0,
        gaps_out = 0,
        border_size = 1,
        resize_on_border = true,
    },

    decoration = {
        rounding = 0,
        rounding_power = 1,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = false,
            xray = true,
            size = 3,
            passes = 2,
            vibrancy = 0.1696,
        },
    },

    misc = {
        force_default_wallpaper = -1, -- 0 or 1 disables the default wallpapers
        disable_hyprland_logo = false,
    },

    layers = {
        -- false keeps new top layers below an existing fullscreen window
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

-- Noctalia surfaces should not play layer animations.
hl.layer_rule({
    name = "noctalia-no-anim",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
    },
    no_anim = true,
})

----------------------------------------------------------------------
-- ANIMATIONS
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/animations/

hl.config({ animations = { enabled = true } })

-- Curves
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

-- Animations
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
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
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

----------------------------------------------------------------------
-- LAYOUTS
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/layouts/

-- Dwindle
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- Master
hl.config({
    master = {
        new_status = "master",
    },
})

-- Scrolling (the default layout set in Look & Feel)
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
        column_width = 0.5,
        follow_focus = 1,
        -- follow_min_visible   = 0.0,
        focus_fit_method = 1, -- 0 = center, 1 = fit
        direction = "right",
        wrap_focus = true,
        wrap_swapcol = true,
    },

    binds = {
        movefocus_cycles_fullscreen = true,
    },
})

----------------------------------------------------------------------
-- INPUT
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/devices/

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0, -- -1.0 to 1.0; 0 leaves it unchanged

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Three-finger horizontal swipe switches workspaces.
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- Per-device override
hl.device({
    name = "sigmachip-usb-mouse",
    sensitivity = -0.4,
})

----------------------------------------------------------------------
-- HELPERS
----------------------------------------------------------------------

-- Layout-aware dispatcher: pick the action matching the active workspace's
-- tiled layout (dwindle or scrolling).
local function layout_bind(bind_table)
    return function()
        local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
        if not workspace then
            return
        end

        local layout = workspace.tiled_layout
        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

-- Floating-workspace mode (simple): float every tiled window on the active
-- workspace, sized and cascaded, and tile back only the ones this mode floated.
-- Already-floating windows (dialogs, Super+F) are left alone. New windows
-- opened on a floating workspace float too. No plugin needed.
local floatMode = {}
local floatCascade = 0
local FLOAT_TAG = "float-mode"

local function float_window(window)
    local monitor = window.monitor
    local width, height = 1200, 800
    if monitor and monitor.width and monitor.scale then
        width = math.min(1500, math.floor(monitor.width / monitor.scale * 0.75))
        height = math.min(900, math.floor(monitor.height / monitor.scale * 0.80))
    end

    hl.dispatch(hl.dsp.window.tag({ tag = "+" .. FLOAT_TAG, window = window }))
    hl.dispatch(hl.dsp.window.float({ action = "on", window = window }))
    hl.dispatch(hl.dsp.window.resize({ x = width, y = height, relative = false, window = window }))
    hl.dispatch(hl.dsp.window.center({ window = window }))

    local step = floatCascade * 36
    floatCascade = (floatCascade + 1) % 4
    if step > 0 then
        hl.dispatch(hl.dsp.window.move({ x = step, y = step, relative = true, window = window }))
    end
end

local function toggle_workspace_floating()
    local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
    if not workspace then
        return
    end
    local id = workspace.id

    if not floatMode[id] then
        floatMode[id] = true
        for _, window in ipairs(hl.get_workspace_windows(workspace)) do
            if not window.floating and (window.fullscreen or 0) == 0 and not window.pinned then
                float_window(window)
            end
        end
    else
        floatMode[id] = nil
        for _, window in ipairs(hl.get_windows({ tag = FLOAT_TAG })) do
            hl.dispatch(hl.dsp.window.tag({ tag = "-" .. FLOAT_TAG, window = window }))
            if window.workspace and window.workspace.id == id then
                hl.dispatch(hl.dsp.window.float({ action = "off", window = window }))
            end
        end
    end
end

-- Windows opened while the workspace is in floating mode float as they open.
hl.on("window.open", function(window)
    local workspace = window.workspace
    if workspace and floatMode[workspace.id] and not window.floating
        and (window.fullscreen or 0) == 0 and not window.pinned then
        float_window(window)
    end
end)

----------------------------------------------------------------------
-- KEYBINDINGS
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/binds/

-- Noctalia
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher")) -- App launcher
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center")) -- Control center
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region")) -- Region screenshot
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd(ipc .. "settings-toggle")) -- Noctalia settings
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard")) -- Clipboard history
hl.bind("ALT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold")) -- Next window
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold reverse")) -- Previous window

-- Applications
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal)) -- Terminal
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager)) -- File manager
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser)) -- Browser

-- Windows
-- Close the focused window; on an empty desktop open the session / power menu.
local function closeWindowOrSession()
    if hl.get_active_window() then
        hl.dispatch(hl.dsp.window.close())
    else
        hl.dispatch(hl.dsp.exec_cmd(ipc .. "panel-toggle session"))
    end
end

hl.bind(mainMod .. " + C", closeWindowOrSession)

hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" })) -- Toggle floating
hl.bind(mainMod .. " + SHIFT + F", toggle_workspace_floating) -- Toggle floating for whole workspace

-- TODO: remove these lines both line do same shit
hl.bind(mainMod .. " + Return", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })) -- Toggle maximize
-- hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })) -- Toggle fullscreen

-- Layouts
hl.bind(
    mainMod .. " + P",
    layout_bind({
        dwindle = hl.dsp.window.pseudo(),
        scrolling = hl.dsp.layout("promote"),
    })
)

hl.bind(
    mainMod .. " + J",
    layout_bind({
        dwindle = hl.dsp.layout("togglesplit"),
        scrolling = hl.dsp.layout("consume_or_expel next"),
    })
)

-- Scrolling layout: columns
hl.bind(mainMod .. " + L", hl.dsp.layout("move +col")) -- Next column (vim right)
hl.bind(mainMod .. " + H", hl.dsp.layout("move -col")) -- Previous column (vim left)
hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("swapcol r"))
-- TODO:
-- make it so that mainmod + return do both + and - colresize conf
-- hl.bind(mainMod .. " + Return", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + backslash", hl.dsp.layout("fit active"))

-- Focus: left/right = columns, up/down = windows in a column (scrolling layout)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Workspaces: mod + [0-9] switches; mod + SHIFT + [0-9] moves the window there
for i = 1, 10 do
    local key = i % 10 -- 10 maps to 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad
hl.bind(mainMod .. " + X", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse: mod + scroll moves through columns (scrolling) or workspaces (dwindle)
hl.bind(
    mainMod .. " + mouse_down",
    layout_bind({
        scrolling = hl.dsp.layout("move +col"),
        dwindle = hl.dsp.focus({ workspace = "e+1" }),
    })
)
hl.bind(
    mainMod .. " + mouse_up",
    layout_bind({
        scrolling = hl.dsp.layout("move -col"),
        dwindle = hl.dsp.focus({ workspace = "e-1" }),
    })
)

-- Drag / resize with LMB / RMB
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media & brightness (Noctalia IPC)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"))

----------------------------------------------------------------------
-- WINDOW RULES
----------------------------------------------------------------------
-- https://wiki.hypr.land/configuring/core/rules/

-- Ignore maximize requests from apps.
local suppressMaximizeRule = hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

-- Fix dragging issues with XWayland windows.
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

-- Noctalia main window floats at a fixed relative size.
hl.window_rule({
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = "monitor_w*0.5625 monitor_h*0.85",
})

-- Hyprland-run window near the bottom-left corner.
hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
})

----------------------------------------------------------------------
-- OPTIONAL EXAMPLES (disabled)
----------------------------------------------------------------------

-- "Smart gaps": no gaps when only one window is on a workspace.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- Layer rules also return a handle that can be toggled.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)
