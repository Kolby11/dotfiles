-- hyprglass: compositor-side liquid glass for MESH's layer surfaces. Only the
-- compositor can see what lies behind a layer surface (windows, other clients'
-- layers, workspace animations), so the refraction is drawn here, not in MESH.
-- Inert unless the plugin is loaded:
--   hyprctl plugin load <hyprglass store path>/lib/hyprglass.so && hyprctl reload
local hg = hl.plugin and hl.plugin.hyprglass
if not hg then
    return
end

-- Modelled on NextKDE's "liquid" preset (github.com/NextKde/NextKde,
-- AppearanceConfigService and kwin/glass-effect): near-zero blur, refraction
-- confined to an edge band, no colour fringing, no body lens and no plugin
-- highlights. Its full-strength 50 px band streaks busy wallpapers, so the band
-- and strength here are about half. The reflection,
-- tint and hairlines are painted by the MESH theme on top.
hg.preset("mesh", {
    inherits = "clear",
    blur_strength = 0.15,
    blur_iterations = 1,
    refraction_strength = 0.4,
    refraction_spread = 0.0,
    chromatic_aberration = 0.0,
    edge_thickness_px = 22,
    edge_height = 0,
    fresnel_strength = 0.0,
    specular_strength = 0.0,
    bevel_strength = 0.0,
    lens_distortion = 0.0,
    tint_color = 0xffffff00,
    noise_strength = 0.0,
    brightness = 1.0,
    contrast = 1.0,
    saturation = 1.0,
    vibrancy = 0.0,
    adaptive_dim = 0.0,
    adaptive_boost = 0.0,
})

-- Bar pills and dock tiles are 36-60 px tall: a thinner lens keeps their
-- centre clear instead of bending in what lies above the bar.
hg.preset("mesh-pill", {
    inherits = "mesh",
    edge_thickness_px = 12,
})

-- Windows keep Hyprland's own blur; only the MESH layers below get glass.
hg.config({ enabled = false, layers = { enabled = true } })

-- `contour` gives each card, pill and panel MESH draws its own glass edge;
-- the threshold sits above the theme's shadow alpha and below its glass fill
-- (liquid-glass theme: shadows 0.03, fills 0.06-0.08).
local presets = {
    ["@mesh/glass-widgets#default"] = "mesh",
    ["@mesh/glass-bar#default"] = "mesh-pill",
    ["@mesh/glass-dock#default"] = "mesh-pill",
    ["@mesh/glass-notifications#default"] = "mesh",
    ["@mesh/glass-dashboard#default"] = "mesh",
    ["@mesh/settings#default"] = "mesh",
    ["@mesh/glass-wallpapers#default"] = "mesh",
}
for namespace, preset in pairs(presets) do
    hg.layer(namespace, { preset = preset, mask_mode = "contour", mask_threshold = 0.04 })
end
