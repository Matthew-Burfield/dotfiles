-- This file is loaded by LazyVim automatically
-- Add your custom keymaps here

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

keymap("n", "<leader>bO", "<cmd>CloseOthersAndWindows<CR>", { desc = "Close other buffers + windows" })
