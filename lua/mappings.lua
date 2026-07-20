require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
map("n", ";", ";", { desc = "Repeat f/F/t/T" })
map("n", '"', '"', { desc = "Register prefix" })
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

map("n", "<C-d>", "<C-d>zz", { desc = "Half page down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up and center" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", { desc = "Find symbols" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<cr>", { desc = "Find oldfiles" })
map("n", "<leader>gd", function()
  -- find and close any gitsigns diff buffer
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.fn.bufname(buf):match("^gitsigns://") then
      vim.api.nvim_win_close(win, true)
      vim.cmd("diffoff")
      return
    end
  end
  require("gitsigns").diffthis()
end, { desc = "Git diff buffer (toggle)" })
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", { desc = "Git preview hunk" })
map("n", "<leader>gu", "<cmd>Gitsigns undo_stage_hunk<cr>", { desc = "Git unstage hunk" })
map("n", "<leader>gb", function()
  local line = vim.fn.line(".")
  local file = vim.fn.expand("%:p")
  local blame = vim.fn.systemlist({ "git", "blame", "-L", line .. "," .. line, "--porcelain", file })
  local sha = blame[1] and blame[1]:match("^(%x+)")
  if not sha or sha:match("^0+$") then
    vim.notify("No commit found for this line", vim.log.levels.WARN)
    return
  end

  local show = vim.fn.systemlist({ "git", "show", sha })
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, show)
  vim.bo[buf].filetype = "git"
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"

  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
  })
  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, silent = true })
  vim.keymap.set("n", "<Esc>", "<cmd>close<cr>", { buffer = buf, silent = true })
end, { desc = "Git blame line (full commit, scrollable)" })
map("n", "<leader>go", function()
  local rev = vim.fn.input("Revision: ", "HEAD~1")
  if rev == "" then
    return
  end
  require("gitsigns").show(rev)
end, { desc = "Git show revision (read-only)" })
map("i", "jk", "<ESC>")

map("n", "<leader>db", function()
  require('dap').toggle_breakpoint()
end, { desc = "Add breakpoint at line" })
map("n", "<leader>dus", function()
  local widgets = require('dap.ui.widgets')
  local sidebar = widgets.sidebar(widgets.scopes)
  sidebar.open()
end, { desc = "Open debugging sidebar" })

map("n", "<leader>dgt", function()
  require('dap-go').debug_test()
end, { desc = "Debug go test" })
map("n", "<leader>dgl", function()
  require('dap-go').debug_last()
end, { desc = "Debug last go test" })

map("n", "<leader>gsj", function()
  vim.cmd("GoTagAdd json")
end, { desc = "Add json struct tags" })
map("n", "<leader>gsy", function()
  vim.cmd("GoTagAdd yaml")
end, { desc = "Add yaml struct tags" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
