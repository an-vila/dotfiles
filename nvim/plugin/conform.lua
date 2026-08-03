vim.pack.add({
	"https://github.com/stevearc/conform.nvim.git",
})

local conform = require("conform")

conform.setup({
	formatters = {
		["markdown-toc"] = {
			condition = function(_, ctx)
				for _, line in ipairs(vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)) do
					if line:find("<!%-%- toc %-%->") then
						return true
					end
				end
			end,
		},
		["markdownlint-cli2"] = {
			condition = function(_, ctx)
				local diag = vim.tbl_filter(function(d)
					return d.source == "markdownlint"
				end, vim.diagnostic.get(ctx.buf))
				return #diag > 0
			end,
		},
	},
	formatters_by_ft = {
		javascript = { "biome-check" },
		typescript = { "biome-check" },
		javascriptreact = { "biome-check" },
		typescriptreact = { "biome-check" },
		css = { "prettier" },
		html = { "prettier" },
		svelte = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		graphql = { "prettier" },
		python = { "black" },
		liquid = { "prettier" },
		lua = { "stylua" },
		markdown = { "prettier", "markdown-toc" },
	},
})

conform.formatters.prettier = {
	args = {
		"--stdin-filepath",
		"$FILENAME",
		"--tab-width",
		"4",
		"--bracket-same-line",
	},
}

conform.formatters.shfmt = {
	prepend_args = { "-i", "4" },
}

vim.keymap.set({ "n", "v" }, "<leader>F", function()
	conform.format({
		lsp_fallback = true,
		async = false,
		timeout_ms = 1000,
	})
end, { desc = "Format whole file or range (in visual mode)" })
