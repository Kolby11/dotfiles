-- Keep launchpad blur and tint on one layer throughout the compositor fade.
hl.layer_rule({
    match = { namespace = "^@mesh/launchpad#.*$" },
    animation = "fade",
    blur = true,
    xray = false,
    ignore_alpha = 0,
})

-- MESH publishes surface-local backdrop-filter regions through the KDE blur
-- protocol. Hyprland additionally requires an explicit layer rule before it
-- will blur layer surfaces and their promoted popup children.
hl.layer_rule({
    match = { namespace = "^@mesh/.*:blur$" },
    blur = true,
    blur_popups = true,
    ignore_alpha = 0,
    xray = false,
})

-- The glass shell's layers get hyprglass on their main surface (custom/hyprglass.lua),
-- which never draws on popups. Tooltips and menus shown as xdg_popups get
-- Hyprland's own blur instead, cut to their visible pixels.
hl.layer_rule({
    match = { namespace = "^@mesh/glass-" },
    blur_popups = true,
    ignore_alpha = 0.02,
})

-- Zen and VS Code need a compositor-level opacity rule (Kitty keeps its own
-- transparency in kitty.conf).
hl.window_rule({
    match = { class = "^zen$" },
    opacity = "1.0 1.0 1.0 override",
})

hl.window_rule({
    match = { class = "^(code|Code)$" },
    opacity = "0.90 0.90 0.90 override",
})

hl.window_rule({
    match = { class = "^Spotify$" },
    opacity = "0.90 0.90 0.90 override",
})
