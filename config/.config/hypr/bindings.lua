-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Personal arrow navigation uses Hyprland workspace and window dispatchers.
o.rebind("SUPER + UP", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.rebind("SUPER + DOWN", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.rebind("SUPER + SHIFT + UP", "Move window to previous workspace", hl.dsp.window.move({ workspace = "m-1" }))
o.rebind("SUPER + SHIFT + DOWN", "Move window to next workspace", hl.dsp.window.move({ workspace = "m+1" }))

-- Swap app list and Omarchy menu shortcuts; leave Super on its own unbound.
o.rebind("SUPER + SPACE", "Apps", { ipc = "omarchy.dock.apps" })
o.rebind("SUPER + ALT + SPACE", "Omarchy menu", { menu = "root" })

-- Switch between windows across regular workspaces with Alt+Tab.
dofile(os.getenv("HOME") .. "/.config/omarchy/plugins/io.github.pablo-merino.altswitch/altswitch.lua")

-- Open or focus Herdr Desktop with the main terminal shortcut.
o.rebind("SUPER + RETURN", "Herdr Desktop", { launch = "herdr-app", focus = "herdr-app" })

o.bind("CTRL + Page_Up", "Screenshot", "omarchy-capture-screenshot")

-- Hyprland's portal registers Hex's action but does not assign its key.
o.bind("SUPER + Page_Up", "Hold to dictate with Hex", hl.dsp.global("anomaly.hex:dictation-LOGO-Page_Up"))

-- Open Files with Super+E.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + E", "File manager", { omarchy = "files" })

-- Pick a color with Super+Shift+C (replaces Hey Calendar).
o.rebind("SUPER + SHIFT + C", "Color picker", "pkill hyprpicker || hyprpicker -a")

-- Toggle pin on a floating window so it follows workspace changes.
o.bind("SUPER + P", "Pin floating window", hl.dsp.window.pin({ window = "active" }))

-- Open the emoji picker with Super+. (replaces Super+Ctrl+E).
hl.unbind("SUPER + CTRL + E")
o.bind("SUPER + PERIOD", "Emojis", { panel = "omarchy.emojis" })
