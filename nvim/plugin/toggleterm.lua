vim.pack.add({ "https://github.com/akinsho/toggleterm.nvim.git" })

require("toggleterm").setup({
	open_mapping = [[<c-\>]],
})

vim.keymap.set("n", "<leader>ts", "<Cmd>TermSelect<CR>", { desc = "Select Terminal" })
vim.keymap.set("n", "<leader>1", "<Cmd>1ToggleTerm<CR>", { desc = "Terminal 1" })
vim.keymap.set("n", "<leader>2", "<Cmd>2ToggleTerm<CR>", { desc = "Terminal 2" })
vim.keymap.set("n", "<leader>3", "<Cmd>3ToggleTerm<CR>", { desc = "Terminal 3" })
