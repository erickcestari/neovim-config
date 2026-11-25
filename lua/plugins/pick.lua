return {
	"nvim-mini/mini.nvim",
	keys = {
		{
			"<leader>f",
			function()
				require("mini.pick").builtin.files()
			end,
			desc = "Find files",
		},
		{
			"<leader>h",
			function()
				require("mini.pick").builtin.help()
			end,
			desc = "Find help",
		},
		{
			"<leader>ls",
			function()
				require("mini.extra").pickers.lsp({ scope = "document_symbol" })
			end,
			desc = "Symbols in file",
		},
		{
			"<leader>lS",
			function()
				require("mini.extra").pickers.lsp({ scope = "workspace_symbol_live" })
			end,
			desc = "Symbols in workspace",
		},
	},
	config = function()
		require("mini.pick").setup()
		require("mini.icons").setup() -- file and symbol-kind icons, also used by render-markdown
	end,
}
