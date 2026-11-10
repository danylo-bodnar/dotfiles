return {
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		"williamboman/mason.nvim",
		opts = {
			ui = {
				border = "rounded",
			},
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
		},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"lua_ls",
				"ts_ls",
				"html",
				"cssls",
				"jsonls",
				"pyright",
				"rust_analyzer",
				"clangd",
				"bashls",
				"yamlls",
				"dockerls",
				"marksman",
				"taplo",
				"graphql",
				"emmet_ls",
				"eslint",
				"lemminx",
				"terraformls",
				"tinymist",
			},
			-- Servers are enabled explicitly below. Automatic enabling would also
			-- start every other Mason package with an LSP mode (e.g. stylua).
			automatic_enable = false,
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"saghen/blink.cmp",
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()
			local servers = {
				lua_ls = {
					settings = {
						Lua = {
							-- lazydev supplies the Neovim runtime and plugin library
							workspace = { checkThirdParty = false },
							telemetry = { enable = false },
						},
					},
				},
				ts_ls = {},
				html = {},
				cssls = {},
				jsonls = {},
				pyright = {},
				rust_analyzer = {},
				clangd = {},
				bashls = {},
				yamlls = {},
				dockerls = {},
				marksman = {},
				taplo = {},
				graphql = {},
				emmet_ls = {},
				eslint = {},
				lemminx = {},
				terraformls = {},
				tinymist = {
					settings = {
						exportPdf = "onType",
						formatterMode = "typstyle",
					},
				},
			}

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
				callback = function(args)
					local bufnr = args.buf
					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
					end
					map("n", "gd", vim.lsp.buf.definition, "Go to definition")
					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
					map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
					map("n", "gt", vim.lsp.buf.type_definition, "Go to type definition")
					-- nowait: don't pause for Neovim's default grn/gra/grr/gri/grt maps
					vim.keymap.set("n", "gr", vim.lsp.buf.references, {
						buffer = bufnr,
						silent = true,
						nowait = true,
						desc = "Go to references",
					})
					map("n", "K", vim.lsp.buf.hover, "Hover documentation")
					map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
				end,
			})

			for server, config in pairs(servers) do
				config.capabilities = capabilities
				vim.lsp.config(server, config)
				vim.lsp.enable({ server })
			end
		end,
	},
}
