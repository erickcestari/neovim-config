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
	},
	config = function()
		require("mini.pick").setup()
	end,
}
