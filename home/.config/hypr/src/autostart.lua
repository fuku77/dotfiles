-- https://github.com/fuku77
 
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

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --all &")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("sudo /home/fuku/.local/bin/gecit run") -- dpi bypass tool
    -- hl.exec_cmd("artix-pipewire-launcher")
    hl.exec_cmd("pipewire")
    hl.exec_cmd("pipewire-pulse")
    hl.exec_cmd("wireplumber")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("noctalia msg brightness-set 100")
    hl.exec_cmd("zen-browser")
    -- hl.exec_cmd("discord")
    -- hl.exec_cmd("spotify-launcher")
    -- hl.exec_cmd("steam")
    -- hl.exec_cmd("keepassxc")
end)
