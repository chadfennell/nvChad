return {
  defaults = { lazy = true },
  install = { colorscheme = { "nvchad" } },

  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate'
  },  -- ADD THIS COMMA

  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require("nvim-treesitter.configs").setup {
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              af = "@function.outer",
              ["if"] = "@function.inner", 
              ap = "@parameter.outer",
              ip = "@parameter.inner",
            },
          },
        },
      }
    end,
  },

  {
    "matze/vim-move",
    keys = {
      { "<A-j>", "<Plug>MoveLineDown", mode = "n" },
      { "<A-k>", "<Plug>MoveLineUp", mode = "n" },
      { "<A-j>", "<Plug>MoveBlockDown", mode = "v" },
      { "<A-k>", "<Plug>MoveBlockUp", mode = "v" },
    },
  },



  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "elixir", "heex" },
        highlight = {
          enable = true,
        },
      }
    end,
  },  -- ADD THIS COMMA

  ui = {
    icons = {
      ft = "",
      lazy = "󰂠 ",
      loaded = "",
      not_loaded = "",
    },
  },

  performance = {
    rtp = {
      disabled_plugins = {
        "2html_plugin",
        -- ... rest
      },
    },
  },
}
