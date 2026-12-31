-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- added for screensharing
hl.env("XDG_CURRENT_DESKTOP","Hyprland")
hl.env("XDG_SESSION_DESKTOP","Hyprland")
hl.env("XDG_SESSION_TYPE","wayland")


-- GTK apps (like nautilus) tell Hyprland which parts of their window to blur, and by default that's none.
-- Turn that off, so they get blurred like every other window
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")
