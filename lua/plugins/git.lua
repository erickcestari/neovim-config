-- VS Code-style git: gutter markers and hunk actions (gitsigns), side-by-side diff with a file panel (diffview).
local vscode_signs = {
	add = { text = "▎" },
	change = { text = "▎" },
	delete = { text = "▸" },
	topdelete = { text = "▸" },
	changedelete = { text = "▎" },
	untracked = { text = "▎" },
}

return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = vscode_signs,
			signs_staged = vscode_signs,
			on_attach = function(bufnr)
				local gs = require("gitsigns")
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
				end
				local function selection()
					return { vim.fn.line("."), vim.fn.line("v") }
				end

				map("n", "]h", function()
					gs.nav_hunk("next")
				end, "Next hunk")
				map("n", "[h", function()
					gs.nav_hunk("prev")
				end, "Previous hunk")
				map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
				map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
				map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
				map("v", "<leader>gs", function()
					gs.stage_hunk(selection())
				end, "Stage selection")
				map("v", "<leader>gr", function()
					gs.reset_hunk(selection())
				end, "Reset selection")
				map("n", "<leader>gb", gs.blame_line, "Blame line")
			end,
		},
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory" },
		keys = {
			{
				"<leader>gd",
				function()
					if next(require("diffview.lib").views) then
						vim.cmd("DiffviewClose")
					else
						vim.cmd("DiffviewOpen")
					end
				end,
				desc = "Toggle diff view",
			},
			{ "<leader>gl", "<cmd>DiffviewFileHistory<CR>", desc = "Repo history (review commits)" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
			{ "<leader>gh", ":DiffviewFileHistory<CR>", mode = "v", desc = "Selected lines history" },
		},
		opts = {
			use_icons = false,
			keymaps = {
				file_panel = { { "n", "q", "<cmd>DiffviewClose<CR>", { desc = "Close diffview" } } },
				file_history_panel = { { "n", "q", "<cmd>DiffviewClose<CR>", { desc = "Close diffview" } } },
			},
			hooks = {
				-- Paint the old side red and the new side green, like VS Code, instead of one shared DiffChange.
				diff_buf_win_enter = function(_, winid, ctx)
					if not ctx.layout_name:match("^diff2") then
						return
					end
					vim.wo[winid].winhighlight = ctx.symbol == "a"
							and "DiffAdd:DiffOldLine,DiffChange:DiffOldLine,DiffText:DiffOldText,DiffTextAdd:DiffOldText"
						or "DiffChange:DiffAdd,DiffText:DiffNewText,DiffTextAdd:DiffNewText"
				end,
			},
		},
	},
}
