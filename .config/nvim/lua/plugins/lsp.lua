return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		-- Shortcuts that only make sense when a language server is attached to the file
		vim.api.nvim_create_autocmd('LspAttach', {
			callback = function(args)
				local bufnr = args.buf
				local map = vim.keymap.set

				map('n', 'gd', vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to definition" })
				map('n', 'K', vim.lsp.buf.hover, { buffer = bufnr, desc = "Hover documentation" })
				map('n', '<leader>vws', vim.lsp.buf.workspace_symbol, { buffer = bufnr, desc = "Search workspace symbols" })
				map('n', '<leader>vd', vim.diagnostic.open_float, { buffer = bufnr, desc = "View diagnostic float" })
				map('n', '[d', vim.diagnostic.goto_next, { buffer = bufnr, desc = "Next diagnostic" })
				map('n', ']d', vim.diagnostic.goto_prev, { buffer = bufnr, desc = "Prev diagnostic" })
				map('n', '<leader>vca', vim.lsp.buf.code_action, { buffer = bufnr, desc = "Code action" })
				map('n', '<leader>vrr', vim.lsp.buf.references, { buffer = bufnr, desc = "Find references" })
				map('n', '<leader>vrn', vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename symbol" })
				map('n', '<F2>', vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename symbol" })
				map('i', '<C-h>', vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature help" })
			end,
		})

		require('mason').setup({})
		require('mason-lspconfig').setup({
			ensure_installed = { 'html', 'cssls', 'emmet_ls', 'ts_ls', 'intelephense', 'gopls', 'lua_ls', 'svelte', 'eslint', 'tailwindcss', 'bashls', 'pyright', 'jsonls', 'yamlls', 'dockerls', 'docker_compose_language_service', 'marksman' },
		})

		vim.lsp.config('*', {
			capabilities = require('blink.cmp').get_lsp_capabilities(),
		})
		vim.lsp.config('lua_ls', {
			settings = {
				Lua = {
					diagnostics = {
						globals = { 'vim' }
					}
				}
			}
		})
		vim.lsp.config('intelephense', {
			filetypes = { "php", "blade" }
		})
	end
}
