return {
	"NeogitOrg/neogit",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"sindrets/diffview.nvim",
		"nvim-telescope/telescope.nvim",
	},
	keys = {
		{ "<leader>gs", function() require("neogit").open() end, desc = "Neogit status" },
		{ "<leader>gc", "<cmd>Neogit commit<CR>", desc = "Neogit commit" },
		{ "<leader>gp", "<cmd>Neogit pull<CR>", desc = "Neogit pull" },
		{ "<leader>gP", "<cmd>Neogit push<CR>", desc = "Neogit push" },
		{ "<leader>gb", "<cmd>Telescope git_branches<CR>", desc = "Telescope git branches" },
		{ "<leader>gB", "<cmd>Gitsigns blame<CR>", desc = "Git blame" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
		{ "<leader>gl", "<cmd>Telescope git_bcommits<CR>", desc = "File log" },
	},
	config = true,
}
