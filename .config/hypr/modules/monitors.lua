hl.monitor({
	output   = "eDP-1",
	mode     = "1920x1080@144",
	position = "0x0",
	scale    = "auto",
	-- disabled = true
})

hl.monitor({
	output   = "HDMI-A-1",
	mode     = "1920x1080@100",
	position = "auto",
	scale    = "1.20",
	-- mirror   = "eDP-1"
	disabled = true
})
