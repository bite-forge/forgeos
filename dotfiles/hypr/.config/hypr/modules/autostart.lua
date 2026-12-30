-- ForgeOS · Autostart
-- Hyprland 0.57.1

-- Este evento se ejecuta al iniciar Hyprland,
-- no cada vez que recargamos la configuración.
hl.on("hyprland.start", function()

    -- Interfaz gráfica
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")

    -- Fondo personalizado
    hl.exec_cmd(
        os.getenv("HOME") ..
        "/.config/hypr/scripts/wallpaper.sh"
    )

    -- Notificaciones
    hl.exec_cmd("mako")

    -- Ventana que pide la contraseña de administrador
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    -- Bloqueo automático
    hl.exec_cmd("hypridle")

    -- Historial del portapapeles. Se vacía en cada inicio de sesión:
    -- guarda en disco todo lo copiado, también contraseñas.
    hl.exec_cmd("cliphist wipe; wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Aplicación de estudio
    hl.exec_cmd("anki")

end)
