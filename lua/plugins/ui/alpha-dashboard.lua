return {
    "goolord/alpha-nvim",
    event = "VimEnter",
    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")
        local fortune = require("alpha.fortune")

        dashboard.section.header.val = {
            "                                                     ",
            "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
            "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
            "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
            "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
            "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
            "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
            "                                                     ",
        }

        dashboard.section.buttons.val = {
            dashboard.button("f", "  > Find file", "<cmd>Telescope find_files hidden=true<CR>"),
            dashboard.button("e", "  > New file",   "<cmd>ene <BAR> startinsert <CR>"),
            dashboard.button("r", "  > Recent",     "<cmd>Telescope oldfiles<CR>"),
            dashboard.button("g", "  > Find Text",       "<cmd>Telescope live_grep<CR>"),
            dashboard.button("p", "  > Projects", "<cmd>Telescope file_browser path=~/projects<CR>"),
            dashboard.button("c", "  > Config", "<cmd>e $MYVIMRC | cd ~/projects/neo-nvim<CR>"),
            dashboard.button("l", "  > Lazy",            "<cmd>Lazy<CR>"),
            dashboard.button("q", "  > Quit NVIM",  "<cmd>qa<CR>"),
        }

        alpha.setup(dashboard.opts)

        dashboard.section.footer.val = fortune()


        vim.cmd([[
        autocmd FileType alpha setlocal nofoldenable
        ]])
    end,
}

