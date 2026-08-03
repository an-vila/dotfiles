vim.pack.add({
  'https://git.barrettruth.com/barrettruth/live-server.nvim',
})

vim.keymap.set("n", "<leader>ls", ":LiveServerStart <Enter>", { desc = "Start live-server" })
vim.keymap.set("n", "<leader>lc", ":LiveServerStop <Enter>", { desc = "Stop live-server" })
