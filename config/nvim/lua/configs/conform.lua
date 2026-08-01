local options = {
	formatters_by_ft = {
		lua = { "stylua" },
		css = { "prettier" },
		csharp = { "csharpier" },
		html = { "prettier" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		graphql = { "prettier" },
		toml = { "taplo" },
		python = { "isort", "black" },
		rust = { "rustfmt" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		bash = { "shfmt" },
		xml = { "xmlformatter" },
		terraform = { "terraform_fmt" },
	},

	format_on_save = {
		timeout_ms = 3000,
		lsp_fallback = true,
	},
}

return options
