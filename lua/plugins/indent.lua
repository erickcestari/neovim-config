-- VS Code-style indent guides: a thin line per indent level, and a darker one for the block under the cursor.
local excluded = { "help", "lazy", "mason", "oil", "checkhealth", "DiffviewFiles", "DiffviewFileHistory" }

return {
	{
		-- Detects each file's indent width (like VS Code's detectIndentation), which also spaces the guides.
		"NMAC427/guess-indent.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			-- No cap: like VS Code, aligned continuation lines get a guide per indent step too.
			indent = { char = "▏", smart_indent_cap = false },
			-- ibl's scope needs a treesitter parser (none for Rust here); mini.indentscope draws it from indentation.
			scope = { enabled = false },
			exclude = { filetypes = excluded },
		},
	},
	{
		"nvim-mini/mini.indentscope",
		event = { "BufReadPost", "BufNewFile" },
		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = excluded,
				callback = function(args)
					vim.b[args.buf].miniindentscope_disable = true
				end,
			})
			vim.api.nvim_create_autocmd("TermOpen", {
				callback = function(args)
					vim.b[args.buf].miniindentscope_disable = true
				end,
			})
		end,
		config = function()
			local indentscope = require("mini.indentscope")
			indentscope.setup({
				symbol = "▏",
				draw = { delay = 0, animation = indentscope.gen_animation.none() },
				-- Like VS Code: the line's innermost block whatever the cursor column; on a block header, the block below it.
				options = { indent_at_cursor = false, try_as_border = true },
			})
		end,
	},
}
