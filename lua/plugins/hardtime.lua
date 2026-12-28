local M = {
	"m4xshen/hardtime.nvim",
	lazy = false,
	command = "Hardtime",
	event = "BufEnter",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"nvim-lua/plenary.nvim",
	},
	opts = {
		-- enabled = false,
		restriction_mode = "hint",
		disabled_keys = {
			["<Up>"] = false,
			["<Down>"] = false,
			["<Left>"] = false,
			["<Right>"] = false,
		},
	},
}

return M
