-- Pops up the available keys after a short pause mid-sequence (e.g. after <leader>).
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		icons = { mappings = false }, -- plain text list instead of per-mapping icons
		spec = {
			{ "<leader>g", group = "git" },
			{ "<leader>l", group = "lsp" },
			{ "<leader>s", group = "split" },
		},
	},
}
