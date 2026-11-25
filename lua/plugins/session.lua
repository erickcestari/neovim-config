-- Per-directory sessions: `nvim` with no file arguments restores the last layout there and saves it on quit.
-- Runs only for bare `nvim`, so quick `nvim file` edits never overwrite a project's session.
return {
	"folke/persistence.nvim",
	lazy = true,
	opts = {},
	init = function()
		-- Terminals would respawn as fresh shells and blank windows as empty splits; leave both out.
		vim.opt.sessionoptions = { "buffers", "curdir", "folds", "help", "tabpages", "winsize" }

		vim.api.nvim_create_autocmd("StdinReadPre", {
			callback = function()
				vim.g.started_with_stdin = true
			end,
		})
		vim.api.nvim_create_autocmd("VimEnter", {
			nested = true, -- restored buffers must fire their own events (filetype, LSP, gitsigns)
			callback = function()
				if vim.fn.argc(-1) == 0 and not vim.g.started_with_stdin then
					require("persistence").load()
				end
			end,
		})
		-- Diffview tabs hold virtual buffers that can't be restored.
		vim.api.nvim_create_autocmd("User", {
			pattern = "PersistenceSavePre",
			callback = function()
				if not package.loaded["diffview"] then
					return
				end
				local lib = require("diffview.lib")
				for _, view in ipairs(vim.list_slice(lib.views)) do
					view:close()
					lib.dispose_view(view)
				end
			end,
		})
	end,
}
