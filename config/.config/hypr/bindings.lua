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

-- Load Dynamic Workspaces; personal arrow bindings below use its provider.
local dynamic_backend = os.getenv("HOME") .. "/.config/omarchy/plugins/hyperoot.workspaces/backend.lua"
local dynamic_file = io.open(dynamic_backend, "r")
if dynamic_file then
  dynamic_file:close()
  dofile(dynamic_backend)
  -- Personal adapter: the plugin exposes actions but assigns no keys.
  o.personal_workspace_navigation = {
    step = function(offset, move_window)
      o.step_dynamic_workspace(offset, move_window)()
    end,
  }
  for index = 1, 10 do
    local key = "code:" .. tostring(index + 9)
    o.rebind("SUPER + " .. key, "Switch to dynamic workspace " .. index, o.focus_dynamic_workspace_index(index))
    o.rebind("SUPER + SHIFT + " .. key, "Move window to dynamic workspace " .. index, o.move_dynamic_workspace_index(index, true))
    o.rebind("SUPER + SHIFT + ALT + " .. key, "Move window silently to dynamic workspace " .. index, o.move_dynamic_workspace_index(index, false))
  end
end

-- Personal arrow bindings delegate to an optional workspace navigation provider.
-- A provider can set o.personal_workspace_navigation.step(offset, move_window).
function o.personal_workspace_step(offset, move_window)
  local function step()
    local provider = o.personal_workspace_navigation
    if provider and type(provider.step) == "function" then
      provider.step(offset, move_window)
      return
    end
    if not move_window then
      hl.dispatch(hl.dsp.focus({ workspace = offset < 0 and "m-1" or "m+1" }))
      return
    end
    local monitor = hl.get_active_monitor()
    local workspace = monitor and monitor.active_workspace
    local window = hl.get_active_window()
    if not monitor or not workspace or workspace.special or not window or window.pinned then return end
    local base = o.workspaces.workspace_id(monitor, 1) - 1
    local slot = workspace.id - base
    local slots = o.workspaces.slots
    if slot < 1 or slot > slots then return end
    local target = (slot - 1 + offset) % slots + 1
    o.workspaces.move_window(target)()
  end
  o.bind_expressions[step] = string.format("o.personal_workspace_step(%d, %s)", offset, tostring(move_window))
  return step
end

o.rebind("SUPER + UP", "Previous workspace", o.personal_workspace_step(-1, false))
o.rebind("SUPER + DOWN", "Next workspace", o.personal_workspace_step(1, false))
o.rebind("SUPER + SHIFT + UP", "Move window to previous workspace", o.personal_workspace_step(-1, true))
o.rebind("SUPER + SHIFT + DOWN", "Move window to next workspace", o.personal_workspace_step(1, true))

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
