-- return {
-- 	{
-- 		"rose-pine/neovim",
-- 		name = "rose-pine",
-- 		lazy = false,
-- 		priority = 1000,
-- 		config = function()
-- 			require("rose-pine").setup({
-- 				variant = "auto",
-- 				dark_variant = "main",
-- 				dim_inactive_windows = false,
-- 				extend_background_behind_borders = true,
-- 				styles = {
-- 					bold = false,
-- 					italic = false,
-- 					transparency = false,
-- 				},
-- 			})
-- 			vim.cmd.colorscheme("rose-pine")
-- 			vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
-- 			vim.api.nvim_set_hl(0, "CursorLine", { bg = "#000000" })
-- 			vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "#000000" })
-- 		end,
-- 	},
-- }

-- --
return {
	{
		"kyzabuilds/xeno.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local xeno = require("xeno")

			-- Don't touch Ghostty at all, theme should only affect nvim
			xeno.setup({
				integrations = {
					ghostty = {
						enabled = false,
					},
				},
			})

			-- Rosé Pine palette
			local rp = {
				base = "#000000", -- pure black instead of stock #191724
				surface = "#1f1d2e",
				overlay = "#26233a",
				muted = "#6e6a86",
				subtle = "#908caa",
				text = "#e0def4",
				love = "#eb6f92",
				gold = "#f6c177",
				rose = "#ebbcba",
				pine = "#31748f",
				foam = "#9ccfd8",
				iris = "#c4a7e7",
				highlight_low = "#21202e",
				highlight_med = "#403d52",
				highlight_high = "#524f67",
			}

			-- Register each palette color as a xeno color family (@name.50 - @name.600)
			for name, hex in pairs(rp) do
				xeno.color(name, hex)
			end

			xeno.theme("rose-pine-black", {
				background = rp.base,
				foreground = rp.text,
				accent = rp.rose,

				-- Keep xeno's automatic shading/derivation off since colors are hand-picked
				properties = {
					contrast = 0.0,
					chroma = 0.0,
					lightness = 0.0,
					variation = 0.0,
				},

				-- Semantic colors, used for diagnostics + several plugin defaults
				red = rp.love,
				orange = rp.rose,
				yellow = rp.gold,
				green = rp.pine,
				cyan = rp.foam,
				blue = rp.foam,
				purple = rp.iris,

				decorations = {
					borders = true,
				},

				highlights = {
					editor = {
						Normal = { fg = rp.text, bg = rp.base },
						NormalNC = { fg = rp.text, bg = rp.base },
						NormalFloat = { fg = rp.text, bg = rp.surface },
						FloatBorder = { fg = rp.highlight_high, bg = rp.surface },
						FloatTitle = { fg = rp.rose, bg = rp.surface },
						EndOfBuffer = { fg = rp.base, bg = rp.base },

						LineNr = { fg = rp.muted, bg = rp.base },
						CursorLineNr = { fg = rp.text, bg = rp.base, bold = true },
						CursorLine = { bg = rp.base },
						CursorColumn = { bg = rp.highlight_low },
						ColorColumn = { bg = rp.highlight_low },

						Visual = { bg = rp.highlight_med },
						VisualNOS = { bg = rp.highlight_med },
						MatchParen = { fg = rp.pine, bold = true },
						WinSeparator = { fg = rp.muted },

						Pmenu = { fg = rp.subtle, bg = rp.surface },
						PmenuSel = { fg = rp.text, bg = rp.highlight_med },
						PmenuSbar = { bg = rp.surface },
						PmenuThumb = { bg = rp.highlight_high },
						PmenuKind = { fg = rp.foam, bg = rp.surface },
						PmenuKindSel = { fg = rp.foam, bg = rp.highlight_med },

						StatusLine = { fg = rp.subtle, bg = rp.surface },
						StatusLineNC = { fg = rp.muted, bg = rp.surface },
						WinBar = { fg = rp.subtle, bg = rp.base },
						WinBarNC = { fg = rp.muted, bg = rp.base },
						TabLine = { fg = rp.muted, bg = rp.surface },
						TabLineFill = { bg = rp.base },
						TabLineSel = { fg = rp.text, bg = rp.highlight_med },

						Folded = { fg = rp.subtle, bg = rp.surface },
						FoldColumn = { fg = rp.muted, bg = rp.base },
						SignColumn = { bg = rp.base },

						Search = { fg = rp.base, bg = rp.gold },
						IncSearch = { fg = rp.base, bg = rp.rose },
						CurSearch = { fg = rp.base, bg = rp.rose },
						Substitute = { fg = rp.base, bg = rp.love },

						NonText = { fg = rp.highlight_high },
						SpecialKey = { fg = rp.highlight_high },
						Whitespace = { fg = rp.highlight_high },

						Title = { fg = rp.rose, bold = true },
						Directory = { fg = rp.foam },
						ErrorMsg = { fg = rp.love },
						WarningMsg = { fg = rp.gold },
						ModeMsg = { fg = rp.subtle },
						MoreMsg = { fg = rp.foam },
						Question = { fg = rp.foam },

						-- Diagnostics
						DiagnosticError = { fg = rp.love },
						DiagnosticWarn = { fg = rp.gold },
						DiagnosticInfo = { fg = rp.foam },
						DiagnosticHint = { fg = rp.iris },
						DiagnosticOk = { fg = rp.pine },
						DiagnosticUnderlineError = { undercurl = true, sp = rp.love },
						DiagnosticUnderlineWarn = { undercurl = true, sp = rp.gold },
						DiagnosticUnderlineInfo = { undercurl = true, sp = rp.foam },
						DiagnosticUnderlineHint = { undercurl = true, sp = rp.iris },
						DiagnosticVirtualTextError = { fg = rp.love, bg = "NONE" },
						DiagnosticVirtualTextWarn = { fg = rp.gold, bg = "NONE" },
						DiagnosticVirtualTextInfo = { fg = rp.foam, bg = "NONE" },
						DiagnosticVirtualTextHint = { fg = rp.iris, bg = "NONE" },

						-- Diff
						DiffAdd = { fg = rp.foam, bg = rp.highlight_low },
						DiffChange = { fg = rp.rose, bg = rp.highlight_low },
						DiffDelete = { fg = rp.love, bg = rp.highlight_low },
						DiffText = { fg = rp.rose, bg = rp.highlight_med },

						SpellBad = { undercurl = true, sp = rp.love },
						SpellCap = { undercurl = true, sp = rp.gold },
						SpellLocal = { undercurl = true, sp = rp.foam },
						SpellRare = { undercurl = true, sp = rp.iris },
					},

					syntax = {
						Comment = { fg = rp.muted, italic = true },
						Keyword = { fg = rp.pine },
						Conditional = { fg = rp.foam },
						Function = { fg = rp.rose },
						Type = { fg = rp.foam },
						String = { fg = rp.gold },
						Number = { fg = rp.rose },
						Boolean = { fg = rp.rose },
						Variable = { fg = rp.text },
						Property = { fg = rp.foam },
						Parameter = { fg = rp.iris },
						Operator = { fg = rp.foam },
						Punctuation = { fg = rp.subtle },
						Tag = { fg = rp.foam },
						Attribute = { fg = rp.gold },
						Constructor = { fg = rp.foam },
						Constant = { fg = rp.gold },

						["@keyword"] = { link = "Keyword" },
						["@keyword.return"] = { link = "Keyword" },
						["@keyword.function"] = { link = "Keyword" },
						["@keyword.conditional"] = { link = "Conditional" },
						["@keyword.repeat"] = { link = "Conditional" },
						["@keyword.operator"] = { link = "Operator" },
						["@keyword.import"] = { fg = rp.foam },
						["@function"] = { link = "Function" },
						["@function.builtin"] = { link = "Function" },
						["@function.method"] = { link = "Function" },
						["@function.macro"] = { link = "Function" },
						["@type"] = { link = "Type" },
						["@type.builtin"] = { fg = rp.iris },
						["@type.definition"] = { link = "Type" },
						["@string"] = { link = "String" },
						["@string.escape"] = { fg = rp.pine },
						["@string.regex"] = { fg = rp.foam },
						["@number"] = { link = "Number" },
						["@boolean"] = { link = "Boolean" },
						["@constant"] = { link = "Constant" },
						["@constant.builtin"] = { fg = rp.pine },
						["@variable"] = { link = "Variable" },
						["@variable.builtin"] = { fg = rp.iris },
						["@variable.parameter"] = { link = "Parameter" },
						["@parameter"] = { link = "Parameter" },
						["@lsp.typemod.parameter.declaration"] = { link = "Parameter" },
						["@variable.member"] = { fg = rp.text },
						["@property"] = { link = "Property" },
						["@constructor"] = { link = "Constructor" },
						["@operator"] = { link = "Operator" },
						["@punctuation"] = { link = "Punctuation" },
						["@punctuation.bracket"] = { link = "Punctuation" },
						["@punctuation.delimiter"] = { link = "Punctuation" },
						["@tag"] = { link = "Tag" },
						["@tag.builtin"] = { fg = rp.foam },
						["@tag.attribute"] = { fg = rp.iris },
						["@tag.delimiter"] = { link = "Punctuation" },
						["@attribute"] = { link = "Attribute" },
						["@attribute.builtin"] = { link = "Attribute" },
						["@comment"] = { link = "Comment" },
						["@comment.todo"] = { fg = rp.gold, bold = true },
						["@comment.error"] = { fg = rp.love, bold = true },
						["@comment.warning"] = { fg = rp.gold, bold = true },
						["@comment.note"] = { fg = rp.foam, bold = true },
						["@markup.heading"] = { fg = rp.rose, bold = true },
						["@markup.link"] = { fg = rp.foam, underline = true },
						["@markup.raw"] = { fg = rp.gold },
						["@markup.strong"] = { fg = rp.text, bold = true },
						["@markup.italic"] = { fg = rp.text, italic = true },
						["@markup.list"] = { fg = rp.pine },
						["@diff.plus"] = { fg = rp.foam },
						["@diff.minus"] = { fg = rp.love },
						["@diff.delta"] = { fg = rp.rose },

						["@field"] = { link = "Property" },
						["@property.declaration"] = { link = "Property" },
						["@module"] = { fg = rp.iris },
						["@module.builtin"] = { fg = rp.iris },

						-- legacy/fallback groups some parsers still rely on
						Identifier = { fg = rp.text },
						Special = { fg = rp.rose },
						SpecialChar = { fg = rp.pine },
						Delimiter = { fg = rp.subtle },
						Structure = { fg = rp.gold },
						StorageClass = { fg = rp.pine },
						PreProc = { fg = rp.pine },
						Define = { fg = rp.pine },
						Macro = { fg = rp.rose },
						Label = { fg = rp.iris },
						Debug = { fg = rp.love },
						Underlined = { fg = rp.foam, underline = true },
						Bold = { bold = true },
						Italic = { italic = true },

						["@lsp.type.variable"] = { link = "@variable" },
						["@lsp.type.property"] = { link = "@property" },
						["@lsp.type.function"] = { link = "@function" },
						["@lsp.type.method"] = { link = "@function.method" },
						["@lsp.type.type"] = { link = "@type" },
						["@lsp.type.keyword"] = { link = "@keyword" },
						["@lsp.type.parameter"] = { link = "@variable.parameter" },
						["@lsp.mod.declaration"] = { clear = true },
						["@lsp.typemod.property.declaration"] = { link = "@property" },
					},

					plugins = {
						["nvim-telescope/telescope.nvim"] = {
							bg = rp.base,
							fg = rp.text,
							border = rp.highlight_high,
						},
						["lewis6991/gitsigns.nvim"] = {
							add_fg = rp.foam,
							change_fg = rp.rose,
							delete_fg = rp.love,
						},
						["folke/which-key.nvim"] = {
							key_fg = rp.rose,
							group_fg = rp.subtle,
							bg = rp.surface,
							border_fg = rp.surface,
						},
						["hrsh7th/nvim-cmp"] = {
							match_fg = rp.rose,
							kind_fg = rp.text,
							menu_fg = rp.subtle,
							item_fg = rp.text,
						},
						["akinsho/bufferline.nvim"] = {
							selected_bg = rp.base,
							visible_bg = rp.base,
							separator = rp.base,
						},
						["lukas-reineke/indent-blankline.nvim"] = {
							scope_fg = rp.highlight_high,
							indent_fg = rp.highlight_low,
						},
					},
				},
			})

			vim.cmd.colorscheme("rose-pine-black")
		end,
	},
}
