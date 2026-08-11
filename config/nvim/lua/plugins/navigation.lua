return {
	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {
			default_file_explorer = true,
			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,
			view_options = {
				show_hidden = true,
			},
			keymaps = {
				["<CR>"] = "actions.select",
				-- override save to skip confirmation entirely
				["<leader>w"] = {
					callback = function()
						require("oil").save({ confirm = false })
					end,
					desc = "Save oil changes without confirmation",
				},
			},
		},
		dependencies = { { "echasnovski/mini.icons", opts = {} } },
	},
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("harpoon"):setup()
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		event = "VimEnter",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
			{ "nvim-telescope/telescope-ui-select.nvim" },
			{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
		},
		config = function()
			local telescope = require("telescope")
			local actions = require("telescope.actions")
			local themes = require("telescope.themes")

			telescope.setup({
				defaults = {
					file_ignore_patterns = {
						"bin/",
						"obj/",
						"Migrations/",
						"migration/",
						"%.dll",
						"%.pdb",
						"%.exe",
						"%.sln",
					},
					mappings = {
						i = {
							["<esc>"] = actions.close,
						},
						n = {
							["q"] = actions.close,
						},
					},
					path_display = { "truncate", "filename_first" },
				},
				extensions = {
					["ui-select"] = {
						themes.get_dropdown(),
					},
				},
			})

			pcall(telescope.load_extension, "fzf")
			pcall(telescope.load_extension, "ui-select")
		end,
	},
}
