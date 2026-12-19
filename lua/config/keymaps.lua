-- Copy entire file to system clipboard
vim.keymap.set("n", "<leader>ya", 'gg"+yG', { desc = "Copy entire file to system clipboard" })

-- Visual entire file to system clipboard
vim.keymap.set("n", "<leader>va", "ggVG", { desc = "Select entire file to system clipboard" })

-- delete all the content from the file
vim.keymap.set("n", "<leader>da", 'gg"+dG', { desc = "delete all the content from the file" })

-- Yank to system clipboard (supports motions e.g. <leader>yG, <leader>y$)
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })

-- Delete without overwriting clipboard
vim.keymap.set({ "n", "x" }, "<leader>D", '"_d', { desc = "Delete without overwriting clipboard" })

-- Paste from system clipboard
vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("x", "<leader>p", '"_d"+P', { desc = "Replace selection with system clipboard" })

-- shows the error/warning in a floating window
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic details" })

-- escape terminal mode with esc
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Move current line/s up/down
vim.keymap.set("n", "<A-k>", "<cmd>move .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<A-j>", "<cmd>move .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("v", "<A-k>", ":move '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("v", "<A-j>", ":move '>+1<CR>gv=gv", { desc = "Move selection down" })
