return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local parsers = {
      "bash",
      "c",
      "cmake",
      "cpp",
      "css",
      "editorconfig",
      "embedded_template",
      "git_config",
      "gitignore",
      "glsl",
      "go",
      "html",
      "hyprlang",
      "java",
      "javascript",
      "json",
      "kitty",
      "lua",
      "make",
      "markdown",
      "markdown_inline",
      "nix",
      "pkl",
      "prisma",
      "python",
      "query",
      "rasi",
      "ron",
      "ruby",
      "rust",
      "scss",
      "sql",
      "toml",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "xml",
      "yaml",
      "zig",
      "zsh",
    }

    -- Async; no-op for already installed parsers.
    require("nvim-treesitter").install(parsers)

    -- nvim-treesitter only installs parsers/queries.
    -- Highlighting is provided by Neovim and must be started per buffer.
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}

