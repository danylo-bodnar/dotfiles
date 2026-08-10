return {
	-- TODO comments highlighting and searching
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		event = { "BufReadPost", "BufNewFile" },
		opts = { signs = true },
	},

	-- TS Autotag (HTML/JSX/TSX/XML auto-close and rename tags)
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
