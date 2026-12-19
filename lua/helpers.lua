local M = {}

function M.install_mason(names)
	local registry = require("mason-registry")
	for _, name in ipairs(names) do
		local pkg = registry.get_package(name)
		if not pkg:is_installed() and not pkg:is_installing() then
			pkg:install()
		end
	end
end

return M
