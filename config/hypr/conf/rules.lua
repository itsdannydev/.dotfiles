--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- See https://wiki.hypr.land/configuring/core/rules/

--------- WINDOW RULES ---------

-- Example window rules that are useful
local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)
hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Keep the markdown viewer readable while typing in another window
hl.window_rule({
    name  = "solid-inlyne",
    match = { class = "^inlyne$" },

    opaque = true,
})



---------- LAYER RULES ---------
-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)


-- Blur behind rofi
hl.layer_rule({
    name  = "blur-rofi",
    match = { namespace = "^rofi$" },
    blur  = true,
    ignore_alpha = 0.2, -- skip the transparent corners outside the rounded border
})

-- Blur behind waybar's groups
hl.layer_rule({
    name  = "blur-waybar",
    match = { namespace = "^waybar$" },
    blur  = true,
    ignore_alpha = 0.5, -- skip the empty space between the groups
})

-- Blur behind mako's notifications, and slide them in from the right
hl.layer_rule({
    name  = "blur-notifications",
    match = { namespace = "^notifications$" },
    blur  = true,
    ignore_alpha = 0.05,
    animation = "slide right",
})
