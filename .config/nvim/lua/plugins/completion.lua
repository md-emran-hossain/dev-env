return {
	"saghen/blink.cmp",
	version = "1.*", -- release builds come with a prebuilt fast matcher
	dependencies = { "rafamadriz/friendly-snippets" },
	event = "InsertEnter",
	opts = {
		keymap = {
			preset = "none",
			["<C-p>"] = { "select_prev", "fallback" },
			["<C-n>"] = { "select_next", "fallback" },
			["<C-y>"] = { "accept", "fallback" },
			["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
			["<C-e>"] = { "hide", "fallback" },
			-- jump between the blanks of a snippet; otherwise Tab works as before
			["<Tab>"] = { "snippet_forward", "fallback" },
			["<S-Tab>"] = { "snippet_backward", "fallback" },
		},
		sources = {
			default = { "path", "lsp", "snippets", "buffer" },
			providers = {
				snippets = { min_keyword_length = 2 },
				buffer = { min_keyword_length = 3 },
			},
		},
	},
}
