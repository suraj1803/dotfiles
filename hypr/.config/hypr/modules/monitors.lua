-- ==========================================================================
-- MONITORS, SCALING & ENVIRONMENT
-- ==========================================================================

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1.25",
})

-- Cursor & toolkit environment variables
hl.env("XCURSOR_THEME", "capitaine-cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Qt / KDE Plasma theming & native Wayland integration
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XDG_MENU_PREFIX", "plasma-")

-- Crisp XWayland rendering on 1.25x fractional scale
hl.config({
	xwayland = {
		enabled = true,
		force_zero_scaling = true,
	},
	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},
})
