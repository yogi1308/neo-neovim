return {
    {
        "mason-org/mason.nvim",
        opts = {}
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                "bashls",
                "clangd",
                "cssls",
                "eslint",
                "html",
                "hyprls",
                "jsonls",
                "lua_ls",
                "prismals",
                "ruff",
                "tailwindcss",
                "ty",
                "vtsls",
                "yamlls",
            },
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    }
}
