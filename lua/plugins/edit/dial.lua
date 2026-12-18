return{
  {
    "monaqa/dial.nvim",
    lazy = false,
    opts = function()
      local augend = require("dial.augend")

      local logical_alias = augend.constant.new({
        elements = { "&&", "||" },
        word = false,
        cyclic = true,
      })

      local ordinal_numbers = augend.constant.new({
        elements = {
          "first",
          "second",
          "third",
          "fourth",
          "fifth",
          "sixth",
          "seventh",
          "eighth",
          "ninth",
          "tenth",
        },
        word = false,
        cyclic = true,
      })

      local months = augend.constant.new({
        elements = {
          "January",
          "February",
          "March",
          "April",
          "May",
          "June",
          "July",
          "August",
          "September",
          "October",
          "November",
          "December",
        },
        word = true,
        cyclic = true,
      })

      return {
        dials_by_ft = {
          css = "css",
          vue = "vue",
          javascript = "typescript",
          typescript = "typescript",
          typescriptreact = "typescript",
          javascriptreact = "typescript",
          json = "json",
          lua = "lua",
          markdown = "markdown",
          sass = "css",
          scss = "css",
          python = "python",
        },
        groups = {
          default = {
            augend.integer.alias.decimal,
            augend.integer.alias.decimal_int,
            augend.integer.alias.hex,
            augend.date.alias["%Y/%m/%d"],
            augend.constant.alias.en_weekday,
            augend.constant.alias.en_weekday_full,
            ordinal_numbers,
            months,
            augend.constant.alias.bool,
            augend.constant.alias.Bool,
            logical_alias,
          },
          vue = {
            augend.constant.new({ elements = { "let", "const" } }),
            augend.hexcolor.new({ case = "lower" }),
            augend.hexcolor.new({ case = "upper" }),
          },
          typescript = {
            augend.constant.new({ elements = { "let", "const" } }),
          },
          css = {
            augend.hexcolor.new({ case = "lower" }),
            augend.hexcolor.new({ case = "upper" }),
          },
          markdown = {
            augend.constant.new({
              elements = { "[ ]", "[x]" },
              word = false,
              cyclic = true,
            }),
            augend.misc.alias.markdown_header,
          },
          json = {
            augend.semver.alias.semver,
          },
          lua = {
            augend.constant.new({
              elements = { "and", "or" },
              word = true,
              cyclic = true,
            }),
          },
          python = {
            augend.constant.new({
              elements = { "and", "or" },
            }),
          },
        },
      }
    end,
    config = function(_, opts)
      local map = require("dial.map")
      local dial_config = require("dial.config")

      local function dial(direction, mode)
        map.manipulate(direction, mode)
        vim.cmd("redraw")
      end

      vim.keymap.set("n", "<A-i>", function() dial("increment", "normal") end, { desc = "Increment" })
      vim.keymap.set("n", "<A-d>", function() dial("decrement", "normal") end, { desc = "Decrement" })
      vim.keymap.set("n", "g<C-a>", function() dial("increment", "gnormal") end, { desc = "Increment sequentially" })
      vim.keymap.set("n", "g<C-x>", function() dial("decrement", "gnormal") end, { desc = "Decrement sequentially" })
      vim.keymap.set("x", "<A-i>", function() dial("increment", "visual") end, { desc = "Increment" })
      vim.keymap.set("x", "<A-d>", function() dial("decrement", "visual") end, { desc = "Decrement" })
      vim.keymap.set("x", "g<C-a>", function() dial("increment", "gvisual") end, { desc = "Increment sequentially" })
      vim.keymap.set("x", "g<C-x>", function() dial("decrement", "gvisual") end, { desc = "Decrement sequentially" })

      local default = opts.groups.default
      local groups = { default = default }
      for name, group in pairs(opts.groups) do
        if name ~= "default" then
          local merged = {}
          vim.list_extend(merged, group)
          vim.list_extend(merged, default)
          groups[name] = merged
        end
      end
      dial_config.augends:register_group(groups)

      local by_ft = {}
      for ft, group_name in pairs(opts.dials_by_ft) do
        by_ft[ft] = groups[group_name]
      end
      dial_config.augends:on_filetype(by_ft)
    end,
  },
}
