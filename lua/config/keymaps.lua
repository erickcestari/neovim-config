-- Ban arrow keys (Ctrl-arrow resize maps below still work)
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
	vim.keymap.set({ "n", "v", "x" }, key, "<Nop>")
	vim.keymap.set("i", key, "<Nop>")
end

-- Resize splits
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>")
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>")
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>")

-- Move lines up/down in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Stay centered when scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Clear search highlight
vim.keymap.set("n", "<Esc>", ":noh<CR>")

-- Quick split
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split horizontally" })

vim.keymap.set("n", "<leader>L", ":Lazy<CR>", { desc = "Plugin manager" })
vim.keymap.set("n", "<leader>e", ":Oil<CR>", { desc = "File explorer" })
vim.keymap.set("n", "<leader>m", ":Mason<CR>", { desc = "LSP installer" })
vim.keymap.set("n", "<leader>o", ":update<CR> :source<CR>", { desc = "Save and source file" })
vim.keymap.set("n", "<leader>w", ":write<CR>", { desc = "Save" })
vim.keymap.set("n", "<leader>q", ":quit<CR>", { desc = "Quit" })
vim.keymap.set({ "n", "v", "x" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set({ "n", "v", "x" }, "<leader>d", '"+d', { desc = "Delete to clipboard" })
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format buffer" })

-- Terminal toggle
local term_buf = nil
local prev_buf = nil

local function toggle_terminal()
	local current_buf = vim.api.nvim_get_current_buf()

	-- If we're in the terminal buffer, go back to previous buffer
	if current_buf == term_buf then
		if prev_buf and vim.api.nvim_buf_is_valid(prev_buf) then
			vim.api.nvim_set_current_buf(prev_buf)
		end
		return
	end

	-- Save current buffer and switch to terminal
	prev_buf = current_buf
	if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
		vim.api.nvim_set_current_buf(term_buf)
	else
		vim.cmd("terminal")
		term_buf = vim.api.nvim_get_current_buf()
	end
	vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>t", toggle_terminal, { desc = "Toggle terminal" })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])
