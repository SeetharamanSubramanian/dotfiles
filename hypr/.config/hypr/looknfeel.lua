-- Personal appearance overrides for Omarchy 4 / Hyprland's Lua configuration.

hl.config({
  general = {
    -- Slightly more breathing room than the Omarchy defaults (5 / 10).
    gaps_in = 6,
    gaps_out = 12,

    -- Drag a window's edge with the mouse to resize it.
    resize_on_border = true,
  },
})

hl.config({
  decoration = {
    rounding = 8,

    -- Soft shadow to separate the rounded corners from the background.
    shadow = {
      enabled = true,
      range = 12,
      render_power = 3,
      color = "rgba(00000044)",
    },

    -- Subtle dim on unfocused windows; makes the focused monitor obvious.
    dim_inactive = true,
    dim_strength = 0.08,
  },
})

-- Keep unfocused windows as opaque as focused ones (Omarchy defaults to
-- 0.96 inactive, 0.985 for browsers); dim_inactive above marks focus instead.
o.window({ tag = "default-opacity" }, { opacity = "0.985 0.985" })
o.window({ tag = "chromium-based-browser" }, { opacity = "1.0 1.0" })
o.window({ tag = "firefox-based-browser" }, { opacity = "1.0 1.0" })

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
