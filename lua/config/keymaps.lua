local map = vim.keymap.set

-- Copy entire file to system clipboard
map(
	"n",
	"<leader>yaa",
	'gg"+yG<C-o><Esc>:lua vim.notify("File copied to system clipboard")<CR>',
	{ desc = "Copy entire file to system clipboard" }
)

-- Select entire file
map("n", "<leader>vaa", "ggVG", { desc = "Select entire file" })

-- Delete all content from file
map("n", "<leader>daa", 'gg"+dG', { desc = "Delete all content from file" })

-- Yank to system clipboard (supports motions e.g. <leader>yG, <leader>y$)
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })

-- Delete without overwriting register
map({ "n", "x" }, "<leader>D", '"_d', { desc = "Delete without overwriting clipboard" })

-- Delete to system clipboard
map({ "n", "x" }, "<leader>d", '"+d', { desc = "Delete to system clipboard" })

-- Paste over by deleting to the black hole register
map("x", "<leader>P", '"_dp', { desc = "Replace selection without overwriting the register" })

-- shows the error/warning in a floating window
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic details" })

-- LSP navigation and code actions
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })

-- Move current line/s up/down
map("n", "<A-k>", "<cmd>move .-2<CR>==", { desc = "Move line up" })
map("n", "<A-j>", "<cmd>move .+1<CR>==", { desc = "Move line down" })
map("v", "<A-k>", ":move '<-2<CR>gv=gv", { desc = "Move selection up" })
map("v", "<A-j>", ":move '>+1<CR>gv=gv", { desc = "Move selection down" })

local function prompt_search_replace()
	local search = vim.fn.input("Search: ", vim.fn.expand("<cword>"))
	if search == "" then return end
	local replace = vim.fn.input("Replace '" .. search .. "' with: ")
	if replace == "" then return end
	local pat = "\\V\\<" .. vim.fn.escape(search, "\\/") .. "\\>"
	local repl = vim.fn.escape(replace, "&~\\/")
	return search, string.format("%%s/%s/%s/gc", pat, repl)
end

-- Replace word under cursor in current file (with confirmation)
map("n", "<leader>ss", function()
	local _, sub = prompt_search_replace()
	if sub then vim.cmd(sub) end
end, { desc = "Replace word in current file" })

-- Replace word across project (with confirmation)
map("n", "<leader>sS", function()
	local search, sub = prompt_search_replace()
	if not sub then return end
	vim.cmd("silent! grep! -F -w -- " .. vim.fn.shellescape(search))
	if #vim.fn.getqflist() == 0 then
		vim.notify("No matches for " .. search, vim.log.levels.WARN)
		return
	end
	vim.cmd("cfdo " .. sub .. " | update")
end, { desc = "Replace word across project" })

-- Don't lose focus of selected text block while shifting tabs
map("v", ">", ">gv", { desc = "Indent selection" })
map("v", "<", "<gv", { desc = "Unindent selection" })

-- Keep search results centered
map("n", "n", "nzzzv", { desc = "Next search result and center" })
map("n", "N", "Nzzzv", { desc = "Previous search result and center" })

-- Jump between windows
map("n", "<C-A-h>", "<C-w>h", { desc = "Jump to left window" })
map("n", "<C-A-j>", "<C-w>j", { desc = "Jump to below window" })
map("n", "<C-A-k>", "<C-w>k", { desc = "Jump to above window" })
map("n", "<C-A-l>", "<C-w>l", { desc = "Jump to right window" })

-- type checkhealth on cmdline
map("n", "<leader>ch", ":checkhealth ", { desc = "Checkhealth" })
