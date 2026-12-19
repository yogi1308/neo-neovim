return {
    {
        "lewis6991/gitsigns.nvim",
        ---@module "gitsigns"
        ---@type Gitsigns.Config
        opts = {},
        keys = {
            { "<leader>gs", ":Gitsigns stage_hunk<CR>", desc = "Gitsigns Stage hunk" },
            { "<leader>gr", ":Gitsigns reset_hunk<CR>", desc = "Gitsigns Reset hunk" },
            { "<leader>gp", ":Gitsigns preview_hunk<CR>", desc = "Gitsigns Preview hunk" },
            { "<leader>gb", ":Gitsigns blame_line<CR>", desc = "Gitsigns Blame line" },
            { "<leader>gd", ":Gitsigns diffthis<CR>", desc = "Gitsigns Diff this" },
            { "<leader>gu", ":Gitsigns undo_stage_hunk<CR>",            desc = "Undo stage hunk" },
            { "<leader>gB", ":Gitsigns toggle_current_line_blame<CR>",  desc = "Toggle line blame" },
        }
    },
    {
        "kdheepak/lazygit.nvim",
        lazy = false,
        cmd = {
            "LazyGit",
            "LazyGitConfig",
            "LazyGitCurrentFile",
            "LazyGitFilter",
            "LazyGitFilterCurrentFile",
        },
        -- optional for floating window border decoration
        dependencies = {
            "nvim-telescope/telescope.nvim",
            "nvim-lua/plenary.nvim",
        },
        keys = {
            { "<leader>lg", ":LazyGit<CR>", desc = "LazyGit" }
        },
        config = function()
            require("telescope").load_extension("lazygit")
        end,
    }
}
