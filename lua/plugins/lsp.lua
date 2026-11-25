return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"mason-org/mason.nvim",
		"mason-org/mason-lspconfig.nvim",
	},
	config = function()
		-- With semantic token deltas, nvim's copy of rust-analyzer's highlights drifts out of sync
		-- (parts of names in the wrong color); full responses stay correct.
		vim.lsp.config("rust_analyzer", {
			on_init = function(client)
				local provider = client.server_capabilities.semanticTokensProvider
				if provider then
					provider.full = true
				end
			end,
		})

		require("mason").setup()
		require("mason-lspconfig").setup({
			ensure_installed = { "rust_analyzer", "lua_ls" },
			automatic_enable = true,
		})

		local capabilities = require("cmp_nvim_lsp").default_capabilities()
		vim.lsp.config("*", { capabilities = capabilities })
	end,
}
