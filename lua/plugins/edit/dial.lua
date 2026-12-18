return {
  {
    "monaqa/dial.nvim",
    lazy = false,
    config = function()
      local map = require("dial.map")
      local augend = require("dial.augend")

      local function dial(direction, mode)
        map.manipulate(direction, mode)
        vim.cmd("redraw")
      end

      vim.keymap.set("n", "<C-a>", function() dial("increment", "normal") end, { desc = "Increment" })
      vim.keymap.set("n", "<C-x>", function() dial("decrement", "normal") end, { desc = "Decrement" })
      vim.keymap.set("x", "<C-a>", function() dial("increment", "visual") end, { desc = "Increment" })
      vim.keymap.set("x", "<C-x>", function() dial("decrement", "visual") end, { desc = "Decrement" })

      require("dial.config").augends:register_group({
        default = {
          augend.integer.alias.decimal,
          augend.integer.alias.decimal_int,
          augend.integer.alias.hex,
          augend.date.alias["%Y-%m-%d"],
          augend.constant.alias.bool,
        },
      })
    end,
  },
}
