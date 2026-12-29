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

				-- Drop duplicate results
				map('n', 'gd', function()
					vim.lsp.buf.definition({ on_list = function(opts)
						local items = vim.list.unique(opts.items, function(i) return i.filename .. i.lnum .. ':' .. i.col end)
						vim.fn.setloclist(0, {}, ' ', { title = opts.title, items = items })
						vim.cmd(#items == 1 and 'silent lfirst' or 'lopen')
					end })
				end, { buffer = bufnr, desc = "Go to definition" })
				map('n', '<leader>vws', vim.lsp.buf.workspace_symbol, { buffer = bufnr, desc = "Search workspace symbols" })
				map('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, { buffer = bufnr, desc = "Next diagnostic" })
				map('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, { buffer = bufnr, desc = "Prev diagnostic" })
			end,
		})

		require('mason').setup({})
		require('mason-lspconfig').setup({
			ensure_installed = { 'html', 'cssls', 'emmet_ls', 'ts_ls', 'intelephense', 'gopls', 'lua_ls', 'svelte', 'eslint', 'tailwindcss', 'bashls', 'pyright', 'jsonls', 'yamlls', 'dockerls', 'docker_compose_language_service', 'marksman', 'kotlin_lsp' },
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
		vim.lsp.config('ts_ls', {
			init_options = {
				plugins = {
					{
						name = 'typescript-svelte-plugin',
						location = vim.fn.expand('$MASON/packages/svelte-language-server'),
						languages = { 'svelte' },
					},
				},
			},
		})
		vim.lsp.config('intelephense', {
			filetypes = { "php", "blade" }
		})
		-- Comes with the Swift toolchain, Mason doesn't have it
		vim.lsp.config('sourcekit', {
			filetypes = { 'swift' }
		})
		vim.lsp.enable('sourcekit')
	end
}
