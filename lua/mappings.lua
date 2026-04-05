require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
map("n", ";", ";", { desc = "Repeat f/F/t/T" })

map("n", "<C-d>", "<C-d>zz", { desc = "Half page down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up and center" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
