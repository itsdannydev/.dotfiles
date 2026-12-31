-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function () 
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

--========================================================================--
--                                                                        --
--                      !!!  KEEP IN SYNC  !!!                            --
--                                                                        --
--  This file and   setup/init.sh   start the same things.                --
--                                                                        --
--    autostart.lua  ->  every time Hyprland starts                       --
--    init.sh        ->  once, at the end of install.sh                   --
--                                                                        --
--  Changed something here? Compare it with init.sh and update that       --
--  file as well.                                                         --
--                                                                        --
--========================================================================--

hl.on("hyprland.start", function()

    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
    hl.exec_cmd("mako")

    -- Wallpaper daemon
    hl.exec_cmd("hyprpaper")

    -- Initialize theme before Waybar starts
    hl.exec_cmd(
        "sh -c '~/.config/hypr/scripts/themectl init; waybar'"
    )

    -- Import Wayland environment for screen sharing
    hl.exec_cmd(
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP GDK_WAYLAND_DISABLE"
    )
    hl.exec_cmd(
        "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP GDK_WAYLAND_DISABLE"
    )

end)
