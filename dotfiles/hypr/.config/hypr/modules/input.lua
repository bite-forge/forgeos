-- ForgeOS · Input
-- Hyprland 0.57.1

hl.config({
    input = {
        -- Teclado español
        kb_layout = "es",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        -- Ratón
        follow_mouse = 1,
        sensitivity = 0,

        -- Touchpad
        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Gestos de tres dedos
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
