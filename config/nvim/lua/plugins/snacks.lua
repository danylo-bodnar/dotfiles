return {
	{
		"folke/snacks.nvim",
		main = "snacks",
		opts = {
			scratch = {
				enabled = true,
			},
			bigfile = {
				enabled = true,
			},
			quickfile = {
				enabled = true,
			},
			indent = {
				enabled = true,
			},
			statuscolumn = {
				enabled = true,
			},
			picker = {
				enabled = true,
			},
		},
		keys = {
			-- scratch
			{
				"<leader>ss",
				function()
					Snacks.scratch()
				end,
				desc = "Toggle scratch buffer",
			},
			{
				"<leader>sp",
				function()
					Snacks.scratch.select()
				end,
				desc = "Select scratch buffer",
			},

			-- explorer (comes bundled with picker)
			{
				"<leader>fe",
				function()
					Snacks.explorer()
				end,
				desc = "File Explorer (snacks)",
			},
		},
	},
}
