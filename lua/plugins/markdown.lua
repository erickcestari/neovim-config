-- In-buffer rendering (render-markdown; raw text on the cursor line and in insert mode)
-- and a live browser preview for what a terminal can't draw, like images.
return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = "markdown",
		dependencies = { "nvim-mini/mini.nvim" },
		keys = {
			{ "<leader>p", "<cmd>RenderMarkdown buf_toggle<CR>", ft = "markdown", desc = "Toggle markdown rendering" },
		},
		config = function()
			require("mini.icons").setup() -- language icons on code blocks
			require("render-markdown").setup({
				latex = { enabled = false }, -- no latex parser or converter installed
				heading = {
					sign = false,
					width = "block",
					left_pad = 1,
					right_pad = 2,
					border = true,
					border_virtual = true,
				},
				code = {
					sign = false,
					width = "block",
					left_pad = 2,
					right_pad = 4,
					min_width = 60,
					border = "thick",
					inline_pad = 1,
				},
				pipe_table = { preset = "round" },
			})
		end,
	},
	{
		"brianhuster/live-preview.nvim",
		cmd = "LivePreview",
		keys = {
			{
				"<leader>P",
				function()
					vim.cmd(require("livepreview").is_running() and "LivePreview close" or "LivePreview start")
				end,
				ft = "markdown",
				desc = "Toggle browser preview",
			},
		},
	},
}
