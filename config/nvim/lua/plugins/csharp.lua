return {
    {
        "seblyng/roslyn.nvim",
        ft = "cs",
        config = function()
            require("roslyn").setup({
                args = {
                    "--logLevel=Information",
                    "--extensionLogDirectory=" .. vim.fs.dirname(vim.lsp.log.get_filename()),
                },
                config = {
                    capabilities = require("blink.cmp").get_lsp_capabilities(),
                    on_attach = function(client, bufnr)
                        -- Your standard LSP keymaps (e.g., gd for go-to-definition) go here
                    end,
                    settings = {
                        ["csharp|background_analysis"] = {
                            dotnet_analyzer_diagnostics_scope = "openFiles",
                            dotnet_compiler_diagnostics_scope = "openFiles",
                        },
                    },
                },
            })

            vim.api.nvim_create_autocmd("BufWritePost", {
                pattern = { "*.cs" },
                group = vim.api.nvim_create_augroup("roslyn-diagnostic-refresh", { clear = true }),
                callback = function()
                    local clients = vim.lsp.get_clients({ bufnr = 0, name = "roslyn" })
                    if #clients == 0 then return end
                    vim.lsp.buf_request(0, "textDocument/diagnostic", nil, function(err, result)
                        if not err and result and result.items then
                            local client = vim.lsp.get_clients({ bufnr = 0, name = "roslyn" })[1]
                            if client then
                                vim.lsp.diagnostic.set(client.id, 0, result.items)
                            end
                        end
                    end)
                end,
            })
        end,
    },
}
