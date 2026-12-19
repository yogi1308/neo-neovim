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
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic details", })
