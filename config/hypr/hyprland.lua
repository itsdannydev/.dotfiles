-- This is an custom fully modularised Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-------------------------------
----- SYSTEM CONFIGURATION ----
-------------------------------
local vars = require("conf.variables")  -- Variables 
require("conf.env")             -- Environment Variables
require("conf.perms")           -- Permissions

-------------------------------
--- HARDWARE CONFIGURATION ----
-------------------------------
require("conf.monitors")        -- Monitors
require("conf.input")           -- Inputs

-------------------------------
---- DESKTOP CONFIGURATION ----
-------------------------------
require("conf.appearance")      -- Appearances & Misc
require("conf.layout")          -- Layout
require("conf.layers")          -- Layers
require("conf.rules")           -- Rules

-------------------------------
---- SESSION CONFIGURATION ----
-------------------------------
require("conf.autostart")       -- Autostart
require("conf.keybinds")        -- Keybinds

