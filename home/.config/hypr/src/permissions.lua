-- https://github.com/fuku77

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

hl.permission({binary = "/usr/(bin|local/bin)/grim", type = "screencopy", mode = "allow"})
hl.permission({binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow"})
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")