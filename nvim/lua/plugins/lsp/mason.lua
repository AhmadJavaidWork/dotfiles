return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{
				"mason-org/mason.nvim",
				opts = {
					ui = {
						icons = {
							package_installed = "✓",
							package_pending = "➜",
							package_uninstalled = "✗",
						},
					},
				},
			},
			"neovim/nvim-lspconfig",
		},
		config = function()
			local lspconfig = require("mason-lspconfig")
			lspconfig.setup({
				ensure_installed = {
					"lua_ls",
					"ts_ls",
					"vue_ls",
					"tailwindcss",
					"zls",
					"gopls",
					"html",
					"cssls",
					"pyright",
					"clangd",
					"templ",
				},
			})
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = {
			ensure_installed = {
				"prettier",
				"gofumpt",
				"lua-language-server",
				"stylua",
				"eslint_d",
			},
		},
	},
}
