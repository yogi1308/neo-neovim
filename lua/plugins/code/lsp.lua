return {
    {
        "mason-org/mason.nvim",
        ---@module "mason"
        ---@type MasonSettings
        opts = {}
    },
    {
        "mason-org/mason-lspconfig.nvim",
        ---@module "mason-lspconfig"
        ---@type MasonLspconfigSettings
        opts = {
            automatic_enable = {
                exclude = { "taplo" },
            },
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
            {
                "mason-org/mason.nvim",
                ---@module "mason"
                ---@type MasonSettings
                opts = {},
            },
            "neovim/nvim-lspconfig",
        },
    }
}
