-- ==========================================
-- ForgeOS · Hyprland 0.57.1
-- Main Configuration
-- ==========================================

local home = os.getenv("HOME")

-- Hardware generado automáticamente
dofile(home .. "/.config/forgeos/hardware-gpu.lua")
dofile(home .. "/.config/forgeos/monitors.lua")

-- Variables de entorno (antes que nada que las use)
require("modules.environment")

-- Apariencia y animaciones
require("modules.appearance")
require("modules.animations")
require("modules.misc")

-- Entrada
require("modules.input")

-- Reglas de ventanas
require("modules.windowrules")

-- Atajos de teclado
require("keybinds")

-- Inicio de servicios
require("modules.autostart")
