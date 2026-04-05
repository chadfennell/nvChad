require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
map("n", ";", ";", { desc = "Repeat f/F/t/T" })

map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
