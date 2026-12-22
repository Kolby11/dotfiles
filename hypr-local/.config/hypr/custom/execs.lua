-- Patch updated Spotify versions in the background without opening the app.
hl.on("hyprland.start", function()
    hl.exec_cmd('if test -x "$HOME/.local/bin/spotify"; then "$HOME/.local/bin/spotify" --prepare-only; fi')
end)
