return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"html", "css", "javascript", "typescript", "tsx", "svelte", "json", "yaml",
			"lua", "vim", "vimdoc", "bash", "query", "markdown", "dockerfile",
			"gitignore", "markdown_inline", "php", "blade", "kotlin", "swift"
		})

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				if pcall(vim.treesitter.start, args.buf) then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
