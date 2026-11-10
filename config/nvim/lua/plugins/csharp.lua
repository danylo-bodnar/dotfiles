return {
    {
        "seblyng/roslyn.nvim",
        ft = "cs",
        -- Must be in init: the plugin starts the server as soon as it loads,
        -- before config runs. roslyn.setup() only takes plugin options, and
        -- capabilities come from blink's global vim.lsp.config.
        init = function()
            vim.lsp.config("roslyn", {
                settings = {
                    ["csharp|background_analysis"] = {
                        dotnet_analyzer_diagnostics_scope = "openFiles",
                        dotnet_compiler_diagnostics_scope = "openFiles",
                    },
                },
            })
        end,
        opts = {},
    },
}
