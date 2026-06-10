require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
map("n", ";", ";", { desc = "Repeat f/F/t/T" })
map("n", '"', '"', { desc = "Register prefix" })
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

map("n", "<C-d>", "<C-d>zz", { desc = "Half page down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up and center" })
map("n", "<leader>fs", "<cmd>Telescope treesitter<cr>", { desc = "Find symbols" })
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
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
