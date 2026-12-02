return {
  {
    "stevearc/conform.nvim",
     event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "gopls",
        "typescript-language-server",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "mfussenegger/nvim-dap",
  },
  {
    "dreamsofcode-io/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function(_, opts)
      require("dap-go").setup(opts)
    end
  },
  {
    "olexsmir/gopher.nvim",
    ft = "go",
    build = function()
      vim.cmd [[silent! GoInstallDeps]]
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
  {
    "sindrets/diffview.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewRefresh",
      "DiffviewFileHistory",
    },
    keys = {
      {
        "<leader>gv",
        function()
          if next(require("diffview.lib").views) == nil then
            vim.cmd("DiffviewOpen")
          else
            vim.cmd("DiffviewClose")
          end
        end,
        desc = "Diffview open/close (toggle)",
      },
      { "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview current file history" },
      { "<leader>gF", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview branch history" },
    },
    opts = {},
  },
  {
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
    opts = {
      ensure_installed = {
        "vim", "lua", "vimdoc", "html", "css", "go", "gomod", "gowork",
      },
    },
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

  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      local function pick_window()
        local wins = vim.tbl_filter(function(w)
          return vim.api.nvim_win_get_config(w).relative == ""
            and vim.bo[vim.api.nvim_win_get_buf(w)].filetype ~= "NvimTree"
        end, vim.api.nvim_tabpage_list_wins(0))
        if #wins <= 1 then return wins[1] end

        local chars = "asdfghjkl"
        local map, saved = {}, {}
        for i, w in ipairs(wins) do
          local c = chars:sub(i, i)
          map[c] = w
          saved[w] = vim.wo[w].winbar
          vim.wo[w].winbar = "%#IncSearch#  " .. c .. "  %*"
        end
        vim.cmd("redraw")
        local ok, ch = pcall(vim.fn.getcharstr)
        for w, v in pairs(saved) do vim.wo[w].winbar = v end
        return ok and map[ch] or nil
      end

      opts.actions = opts.actions or {}
      opts.actions.open_file = opts.actions.open_file or {}
      opts.actions.open_file.window_picker = {
        enable = true,
        picker = pick_window,
      }
      return opts
    end,
  },

}

