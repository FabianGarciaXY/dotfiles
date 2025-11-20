
-- LSP Configurations --
local lspconfig = require('config.utils').get_package('lspconfig')

if lspconfig then
	-- Lua
	lspconfig.lua_ls.setup({
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
			},
		},
		on_attach = function()
		end,
	})

	lspconfig.pyright.setup{}
end

