-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
hl.config({
  scrolling = {
    -- Show one full-width column (100%) at a time.
    column_width = 1.0,
  },
})

-- Keep adjacent scrolling windows outside the monitor edges.
hl.config({
  general = {
    gaps_out = { top = 10, right = 0, bottom = 10, left = 0 },
  },
})

-- Keep the pointer in place when focusing another window or workspace.
hl.config({
  cursor = {
    no_warps = true,
    warp_on_change_workspace = 0,
  },
})

-- Fit the Omarchy banner at 13 pt. Match the tag so this also wins on Hyprland's tag recheck.
o.window({ class = [[org\.omarchy\.terminal]], tag = "floating-window" }, { size = { 1000, 600 } })

-- Open Nautilus (Files) floating and centered by default (toggle tiling anytime with SUPER + T).
o.window("^org\\.gnome\\.Nautilus$", { tag = "+floating-window" })
