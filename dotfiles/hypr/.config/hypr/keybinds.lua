-- ForgeOS · Keybinds
-- Hyprland 0.57.1

local mod = "SUPER"

local apps = {
    terminal = "kitty",
    files = "thunar",
    menu = "wofi --show drun",
    browser = "brave-origin",
    study = "obsidian",
    code = "code",
    editor = "gedit",
}

-- Aplicaciones
local shortcuts = {
    K = apps.terminal,
    E = apps.files,
    A = apps.menu,
    B = apps.browser,
    O = apps.study,
    V = apps.code,
    G = apps.editor,
    C = "cliphist list | wofi --dmenu | cliphist decode | wl-copy",
    L = "hyprlock",
}

for key, command in pairs(shortcuts) do
    hl.bind(mod .. " + " .. key, hl.dsp.exec_cmd(command))
end

-- Gestión de ventanas
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + W", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
-- Pantalla completa
hl.bind(mod .. " + F",
    hl.dsp.window.fullscreen({
        mode = "fullscreen",
        action = "toggle",
    })
)

-- Maximizar manteniendo la barra y los márgenes
hl.bind(mod .. " + SHIFT + F",
    hl.dsp.window.fullscreen({
        mode = "maximized",
        action = "toggle",
    })
)
hl.bind(
    mod .. " + SHIFT + M",
    hl.dsp.exec_cmd(
        "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
    )
)

-- Foco y movimiento
local directions = {
    left = "left",
    right = "right",
    up = "up",
    down = "down",
}

for key, direction in pairs(directions) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = direction }))
    hl.bind(mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ direction = direction }))
end

-- SUPER + CTRL + flechas
local resize_step = 20

local resize_directions = {
    left  = { x = -resize_step, y = 0 },
    right = { x = resize_step, y = 0 },
    up    = { x = 0, y = -resize_step },
    down  = { x = 0, y = resize_step },
}

for key, delta in pairs(resize_directions) do
    hl.bind(
        mod .. " + CTRL + " .. key,
        hl.dsp.window.resize({
            x = delta.x,
            y = delta.y,
            relative = true,
        }),
        { repeating = true }
    )
end

-- Escritorios 1-10
for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(mod .. " + " .. key,
        hl.dsp.focus({ workspace = i }))

    hl.bind(mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i }))
end

-- Workspace especial
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + grave",
    hl.dsp.window.move({ workspace = "special:magic" }))

-- Rueda y ratón
hl.bind(mod .. " + mouse_down",
    hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mod .. " + mouse_up",
    hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mod .. " + mouse:272",
    hl.dsp.window.drag(), { mouse = true })

hl.bind(mod .. " + mouse:273",
    hl.dsp.window.resize(), { mouse = true })

-- Capturas
hl.bind(mod .. " + SHIFT + S",
    hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f -'))

hl.bind("Print",
    hl.dsp.exec_cmd("grim - | wl-copy"))

hl.bind(mod .. " + Print",
    hl.dsp.exec_cmd('mkdir -p ~/Pictures/Screenshots && grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +%Y%m%d-%H%M%S).png'))

-- Volumen
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true })

hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true })

-- Brillo
hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl set +5%"),
    { repeating = true })

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl set 5%-"),
    { repeating = true })

-- Multimedia
local media = {
    XF86AudioNext = "playerctl next",
    XF86AudioPause = "playerctl play-pause",
    XF86AudioPlay = "playerctl play-pause",
    XF86AudioPrev = "playerctl previous",
}

for key, command in pairs(media) do
    hl.bind(key, hl.dsp.exec_cmd(command), { locked = true })
end
