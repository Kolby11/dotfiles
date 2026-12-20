-- Personal general Hyprland settings.
--
-- This file is Stow-owned. Two generated, untracked siblings are loaded here
-- when they exist:
--   custom/look.lua     the active "look" theme's decoration/blur/animation
--                       overrides (written by the `look` CLI)
--   custom/plugins.lua  Nix-built Hyprland plugin loads (written by Home
--                       Manager's writeHyprlandNixOverrides activation)
-- Both are optional; with neither present the upstream illogical-impulse
-- defaults stand. `package.loaded[...] = nil` lets `hyprctl reload` re-read an
-- edited file instead of returning the cached module.

-- Slightly roomier gaps than upstream (4/5). Set before the look so a look
-- can still override them.
hl.config({
    input = {
        kb_layout = "us,sk",
        kb_variant = ",qwerty",
        kb_options = "grp:alt_shift_toggle",
    },
    general = {
        gaps_in = 6,
        gaps_out = 10,
        snap = {
            window_gap = 6,
            monitor_gap = 10,
        },
        -- Slight visible border; upstream's 1px low-alpha grey barely shows.
        -- Colours are the current Matugen primary / outline_variant.
        border_size = 2,
        col = {
            active_border   = "rgba(96d1ccaa)",
            inactive_border = "rgba(3f494788)",
        },
    },
})

package.loaded["custom.look"] = nil
pcall(require, "custom.look")

package.loaded["custom.plugins"] = nil
pcall(require, "custom.plugins")

package.loaded["custom.hyprglass"] = nil
pcall(require, "custom.hyprglass")
