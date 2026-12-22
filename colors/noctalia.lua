local ok, matugen = pcall(require, "matugen")
if ok then
	pcall(matugen.setup)
	vim.g.colors_name = "noctalia"
else
	vim.cmd.colorscheme("github_dark_high_contrast")
end
