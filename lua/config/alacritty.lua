-- Switches Alacritty to VS Code's text size and line height while Neovim runs and restores it on exit, via `alacritty msg`.
-- Font settings are per Alacritty window, so inside tmux every pane of that window changes too.
-- VS Code: editor.fontSize 14 at window.zoomLevel -1 is 11.7px (8.75pt); lineHeight 1.8 gives 21px rows (15px + 6).
local settings = { "font.size=8.75", "font.offset.y=6", "font.glyph_offset.y=3" } -- normal is size 10.0, offset 2

local function env(name)
	if not vim.env.TMUX then
		return vim.env[name]
	end
	-- Inside tmux the process env is from whichever Alacritty started the server, possibly another window;
	-- trust only the session env, refreshed on attach (update-environment in ~/.tmux.conf).
	local out = vim.fn.system({ "tmux", "show-environment", name })
	return vim.v.shell_error == 0 and out:match("^" .. name .. "=(.-)%s*$") or nil
end

local function alacritty(args)
	local id, socket = env("ALACRITTY_WINDOW_ID"), env("ALACRITTY_SOCKET")
	if not (id and socket) or vim.fn.executable("alacritty") == 0 then
		return
	end
	return vim.system(vim.list_extend({ "alacritty", "msg", "--socket", socket, "config", "--window-id", id }, args))
end

local function apply()
	alacritty(settings)
end

local function restore()
	local job = alacritty({ "--reset" })
	if job then
		job:wait(1000) -- finish before Neovim exits and the terminal is handed back
	end
end

local group = vim.api.nvim_create_augroup("alacritty_font", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "VimResume" }, { group = group, callback = apply })
vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, { group = group, callback = restore })
