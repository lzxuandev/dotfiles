hl.window_rule({ name  = "fix-xwayland-drags", match = { class      = "^$", title      = "^$", xwayland   = true, float      = true, fullscreen = false, pin        = false, }, no_focus = true, })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[true]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[true]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[true]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[true]" }, rounding = 0 })

hl.workspace_rule({ workspace = "w[tv1]s[true]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]s[true]", gaps_out = 0, gaps_in = 0 })

--  workspace
hl.workspace_rule({ workspace = "f[1]s[true]", gaps_out = 0, gaps_in = 0, })
hl.workspace_rule({ workspace = "w[tv1]s[false]f[-1]", gaps_out = { top = 60, right = 180, bottom = 60, left = 180, }, gaps_in = 0, })
hl.workspace_rule({ workspace = "f[1]s[false]", gaps_out = 10, gaps_in = 0, })

hl.workspace_rule({ workspace = "1", persistent = true })
hl.workspace_rule({ workspace = "2", persistent = true })
hl.workspace_rule({ workspace = "3", persistent = true })
hl.workspace_rule({ workspace = "4", persistent = true })
hl.workspace_rule({ workspace = "5", persistent = true })
hl.workspace_rule({ workspace = "special:scratchpad", no_border = false, border_size = 1 })

hl.layer_rule({ match = { namespace = "rofi"}, animation = "fade", })
hl.layer_rule({ match = { namespace = "notifications"}, animation = "slide", })
