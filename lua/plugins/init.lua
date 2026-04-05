return {
  {
    "stevearc/conform.nvim",
     event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
    },
  },
  "elixir-tools/elixir-tools.nvim",
  version = "*",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local elixir = require("elixir")
    local elixirls = require("elixir.elixirls")

    elixir.setup {
      nextls = {enable = true},
      elixirls = {
        enable = true,
        settings = elixirls.settings {
          dialyzerEnabled = false,
          enableTestLenses = false,
        },
        on_attach = function(client, bufnr)
          vim.keymap.set("n", "<space>fp", ":ElixirFromPipe<cr>", { buffer = true, noremap = true })
          vim.keymap.set("n", "<space>tp", ":ElixirToPipe<cr>", { buffer = true, noremap = true })
          vim.keymap.set("v", "<space>em", ":ElixirExpandMacro<cr>", { buffer = true, noremap = true })
        end,
      },
      projectionist = {
        enable = true
      }
    }
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
  },

    {
    'MagicDuck/grug-far.nvim',
    lazy = false,
    -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
    -- additional lazy config to defer loading is not really needed...
    config = function()
      -- optional setup call to override plugin options
      -- alternatively you can set options with vim.g.grug_far = { ... }
      require('grug-far').setup({
        -- options, see Configuration section below
        -- there are no required options atm
      });
    end
  },
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
  },

  {
    "echasnovski/mini.ai",
    lazy = false,
    dependencies = "nvim-treesitter/nvim-treesitter-textobjects",
    config = function()
      local ai = require("mini.ai")
      local spec = ai.gen_spec.treesitter
      ai.setup {
        custom_textobjects = {
          f = spec({ a = "@function.outer", i = "@function.inner" }),
          a = spec({ a = "@parameter.outer", i = "@parameter.inner" }),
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

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
    -- 	"nvim-treesitter/nvim-treesitter",
    -- 	opts = {
      -- 		ensure_installed = {
        -- 			"vim", "lua", "vimdoc",
        --      "html", "css"
        -- 		},
        -- 	},
        -- },
      }

