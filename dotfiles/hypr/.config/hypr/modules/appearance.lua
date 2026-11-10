-- ForgeOS · Appearance
-- Hyprland 0.57.1

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 1,

        col = {
            active_border = {
                colors = {
                    "rgba(ffffffee)",
                    "rgba(aaaaaabb)"
                },
                angle = 45,
            },
            inactive_border = "rgba(2a2a2aaa)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 0.95,

        shadow = {
            enabled = true,
            range = 10,
            render_power = 2,
            color = "rgba(00000088)",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            vibrancy = 0.17,
        },
    },
})
