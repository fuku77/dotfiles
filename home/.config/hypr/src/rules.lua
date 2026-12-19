-- https://github.com/fuku77

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

require("src.user")

-- for easier multi-match window rules (like sending all games to workspace 5)
-- note that it wraps everything up in "^$" (exact match)
local function match_any(list)
    return "^(" .. table.concat(list, "|") .. ")$"
end

-- See https://wiki.hypr.land/configuring/core/rules/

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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- User windowrules
hl.window_rule({
    name = "picture-in-picture",
    match = { 
        title = "^(Picture-in-Picture|Picture in picture)$"
    },
    float = true,
    move = {"monitor_w - window_w - "..GapsOut, "monitor_h - window_h - "..GapsOut},
    keep_aspect_ratio = true
})

hl.window_rule({
    name = "bitwarden-float",
    match = {
        class = "^brave-nngceckbapebfimnlniiiahkandclblb-.*$"
    },
    float = true,
    --border_size = 0
})


-- Workspaces
hl.window_rule({
    name = "Browser (1)",
    match = {
        class = match_any({
            "Firefox",
            "brave-browser",
	    "zen"
        })
    },
    workspace = "1"
})

hl.window_rule({
    name = "Coding/Work (2)",
    match = {
        class = match_any({
            "Code - OSS",
            "com.microsoft.VSCode",
	    "kicad"
        })
    },
    workspace = "2"
})

hl.window_rule({
    name = "Chatting (3)",
    match = {
        class = match_any({
            "discord"
        })
    },
    workspace = "3"
})

hl.window_rule({
    name = "Music (4)",
    match = {
        class = match_any({
            "spotify"
        })
    },
    workspace = "4"
})

hl.window_rule({
    name = "Games (5)",
    match = {
        class = match_any({
            "steam_app_[0-9]+",
            "gamescope",
            [[com\.factorio\.Factorio]], -- [[...]] avoids double-escaping backslashes
            "hl2_linux",
            "tf_linux64",
            [[deadlock\.exe]],
            [[org\.vinegarhq\.Sober]],
        }),
    },
    workspace = "5",
    confine_pointer = true,
})

hl.window_rule({
    name = "Steam/Game Launchers (6)",
    match = {
        class = match_any({
            "steam"
        })
    },
    workspace = "6"
})

hl.window_rule({
    name = "VPN (7)",
    match = {
        class = match_any({
            "Throne"
        })
    },
    workspace = "7"
})

hl.window_rule({
    name = "Passwords (8)",
    match = {
        class = match_any({
            [[org\.keepassxc\.KeePassXC]]
        })
    },
    workspace = "8"
})



-- noctalia
hl.layer_rule({
    name = "noctalia",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
    },
    no_anim = true,
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
