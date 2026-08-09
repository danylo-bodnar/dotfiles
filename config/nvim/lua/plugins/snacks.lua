return {
	{
		"folke/snacks.nvim",
		main = "snacks",
		opts = {
			scratch = {
				enabled = true,
			},
		},
		keys = {
			{ "<leader>ss", function() Snacks.scratch() end, desc = "Toggle scratch buffer" },
			{ "<leader>sp", function() Snacks.scratch.select() end, desc = "Select scratch buffer" },
		},
	},
}