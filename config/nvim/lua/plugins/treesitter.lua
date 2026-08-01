return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter")

			treesitter.install({
				"lua",
				"vim",
				"vimdoc",
				"query",
				"c_sharp",
				"c",
				"cpp",
				"go",
				"rust",
				"zig",
				"swift",
				"kotlin",
				"java",
				"ruby",
				"php",
				"elixir",
				"haskell",
				"scala",
				"r",
				"python",
				"javascript",
				"typescript",
				"tsx",
				"html",
				"css",
				"scss",
				"json",
				"yaml",
				"toml",
				"markdown",
				"bash",
				"zsh",
				"fish",
				"dockerfile",
				"gitignore",
				"gitcommit",
				"graphql",
				"http",
				"regex",
				"sql",
				"xml",
				"ini",
				"make",
				"cmake",
				"diff",
				"typst",
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					pcall(vim.treesitter.start)
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = {
					lookahead = true,
				},
			})

			local ts = require("nvim-treesitter-textobjects.select")
			local map = function(lhs, query)
				vim.keymap.set({ "x", "o" }, lhs, function()
					ts.select_textobject(query)
				end, { desc = query })
			end

			map("af", "@function.outer")
			map("if", "@function.inner")
			map("ac", "@class.outer")
			map("ic", "@class.inner")
			map("aa", "@parameter.outer")
			map("ia", "@parameter.inner")
		end,
	},
}
