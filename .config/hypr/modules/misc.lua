hl.config({
    misc = {
        force_default_wallpaper = 1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
        close_special_on_empty  = false,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms  = true,
    },

    binds = {
        hide_special_on_workspace_change = true,
        scroll_event_delay = 50
    },

	xwayland = {
		force_zero_scaling = true
	}

})
