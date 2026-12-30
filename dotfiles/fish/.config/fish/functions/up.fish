function up --description 'Actualización completa del sistema Arch'
    if not command -q paru
        echo "up: falta paru"
        return 1
    end

    # Sin --noconfirm: los cambios del AUR hay que leerlos antes de aceptar.
    echo "→ Actualizando paquetes (repositorios + AUR)..."
    paru -Syu; or return 1

    echo
    echo "→ Paquetes huérfanos..."
    set -l orphans (pacman -Qtdq 2>/dev/null)
    if test (count $orphans) -gt 0
        # pacman enseña la lista y pregunta antes de borrar
        sudo pacman -Rns $orphans
    else
        echo "  (ninguno)"
    end

    echo
    echo "→ Limpiando caché antigua (manteniendo últimas 3 versiones)..."
    if command -q paccache
        sudo paccache -rk3
    else
        echo "  paccache no instalado (sudo pacman -S pacman-contrib)"
    end

    echo
    echo "✓ Sistema actualizado"
end
