-- https://github.com/fuku77

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us,tr",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:win_space_toggle",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        scroll_factor = 0.6,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })

hl.device ({ -- thinkpad trackpoint
    name = "elan-trackpoint",
    sensitivity = -0.3,
    scroll_factor = 0.6
})