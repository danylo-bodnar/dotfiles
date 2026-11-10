local options = {
	formatters_by_ft = {
		lua = { "stylua" },
		css = { "prettier" },
		html = { "prettier" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		graphql = { "prettier" },
		toml = { "taplo" },
		python = { "isort", "black" },
		rust = { "rustfmt" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		xml = { "xmlformatter" },
		terraform = { "terraform_fmt" },
	},

	format_on_save = {
		timeout_ms = 3000,
		lsp_format = "fallback",
	},
}

return options
