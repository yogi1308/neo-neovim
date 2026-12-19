return {{
  "folke/which-key.nvim",
  event = "VeryLazy",
  ---@module "which-key"
  ---@type wk.Opts
  opts = {
    preset = "helix"
  }},
  -- Lua
    {
                "folke/persistence.nvim",
        event = "BufReadPre", -- This ensures it only loads when you open a file
        ---@module "persistence"
        ---@type Persistence.Config
        opts = {
            -- add any custom options here if needed, or leave empty
        },
        keys = {
            -- Restore the session for the current directory
            {
                "<leader>qs",
                function()
                    require("persistence").load()
                end,
                desc = "Restore Session",
            },

            -- Select a session to load
            {
                "<leader>qS",
                function()
                    require("persistence").select()
                end,
                desc = "Select Session",
            },

            -- Restore the last session
            {
                "<leader>ql",
                function()
                    require("persistence").load({ last = true })
                end,
                desc = "Restore Last Session",
            },

            -- Stop persistence (session won't be saved on exit)
            {
                "<leader>qd",
                function()
                    require("persistence").stop()
                end,
                desc = "Don't Save Current Session",
            },
        },

    },
}
