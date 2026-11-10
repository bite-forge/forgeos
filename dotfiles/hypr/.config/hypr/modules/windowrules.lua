-- ForgeOS · Window Rules
-- Hyprland 0.57.1

-- Evitar eventos de maximización
hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

-- Corrección de ventanas XWayland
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

-- Diálogos y herramientas flotantes
hl.window_rule({
    name = "float-dialogs",
    match = {
        class = "^(pavucontrol|nwg-look|blueman-manager|nm-connection-editor|thunar)$",
    },
    float = true,
})

-- Transparencia de Kitty
hl.window_rule({
    name = "kitty-opacity",
    match = {
        class = "^(kitty)$",
    },
    opacity = "0.85 0.75",
})

-- Transparencia de Thunar
hl.window_rule({
    name = "thunar-opacity",
    match = {
        class = "^(thunar)$",
    },
    opacity = "0.92 0.85",
})
