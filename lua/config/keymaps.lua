local map = vim.keymap.set

-- Copy entire file to system clipboard
map("n", "<leader>yaa", 'gg"+yG', { desc = "Copy entire file to system clipboard" })

-- Visual entire file to system clipboard
map("n", "<leader>vaa", "ggVG", { desc = "Select entire file to system clipboard" })

-- delete all the content from the file
map("n", "<leader>daa", 'gg"+dG', { desc = "delete all the content from the file" })

-- Yank to system clipboard (supports motions e.g. <leader>yG, <leader>y$)
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })

-- Delete without overwriting clipboard
map({ "n", "x" }, "<leader>D", '"_d', { desc = "Delete without overwriting clipboard" })

-- Paste from system clipboard
map("n", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
map("x", "<leader>p", '"_d"+P', { desc = "Replace selection with system clipboard" })

-- shows the error/warning in a floating window
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic details" })

-- Move current line/s up/down
map("n", "<A-k>", "<cmd>move .-2<CR>==", { desc = "Move line up" })
map("n", "<A-j>", "<cmd>move .+1<CR>==", { desc = "Move line down" })
map("v", "<A-k>", ":move '<-2<CR>gv=gv", { desc = "Move selection up" })
map("v", "<A-j>", ":move '>+1<CR>gv=gv", { desc = "Move selection down" })

-- Replace word under cursor in current file (with confirmation)
map("n", "<leader>ss", function()
	local word = vim.fn.expand("<cword>")
	local replace = vim.fn.input("Replace '" .. word .. "' with: ")
	if replace ~= "" then
		vim.cmd(string.format("%%s/\\<%s\\>/%s/gc", word, replace))
	end
end)
