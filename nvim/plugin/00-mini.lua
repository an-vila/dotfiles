vim.pack.add({ "https://www.github.com/nvim-mini/mini.nvim" })

require("mini.ai").setup({})
require("mini.comment").setup({})
require("mini.indentscope").setup({})
require("mini.pairs").setup({})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})
require("mini.icons").setup({})
require("mini.bufremove").setup({})
require("mini.files").setup({
	mappings = {
		go_in = "L",
		go_in_plus = "<CR>",
		go_out = "-",
		go_out_plus = "H",
	},
})

require("mini.surround").setup({
	highlight_duration = 300,

	mapping = {
		add = "sa",
		delete = "sd",
		find = "sf",
		find_left = "sF",
		highlight = "sh",
		replace = "sr",
		update_n_lines = "sn",

		suffix_last = "l",
		suffix_next = "n",
	},
})

vim.api.nvim_create_autocmd("CursorMoved", {
	pattern = "*",
	callback = function()
		require("mini.trailspace").unhighlight()
	end,
})

vim.keymap.set("n", "<leader>ee", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini files" })

vim.keymap.set("n", "<leader>ef", function()
	MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
	MiniFiles.reveal_cwd()
end, { desc = "Toggle into currently opened file" })

vim.keymap.set("n", "<leader>cw", function()
	require("mini.trailspace").trim()
end, { desc = "Erase whitespace" })

vim.keymap.set("n", "<leader>bd", function()
	require("mini.bufremove").delete(0, false)
end, { desc = "Close buffer" })
