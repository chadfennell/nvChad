local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    elixir = { "mix" },
    heex = { "mix" },
    eelixir = { "mix" },
    go = { "gofumpt", "goimports_reviser", "golines" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    mix = {
      command = "mix",
      args = { "format", "-" },
      stdin = true,
    },
    gofumpt = {
      command = "gofumpt",
      stdin = true,
    },
    goimports_reviser = {
      command = "goimports-reviser",
      args = { "-rm-unused" },
      stdin = true,
    },
    golines = {
      command = "golines",
      args = { "--max-len", "120" },
      stdin = true,
    },
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
  -- format_on_save = {
    --   -- These options will be passed to conform.format()
    --   timeout_ms = 500,
    --   lsp_fallback = true,
    -- },
  }

  return options
