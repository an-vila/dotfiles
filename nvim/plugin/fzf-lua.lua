vim.pack.add({
	"https://www.github.com/ibhagwan/fzf-lua",
})

require("fzf-lua").setup({})

vim.keymap.set("n", "<leader><leader>", function()
	require("fzf-lua").files()
end, { desc = "FZF Files" })

vim.keymap.set("n", "<leader>fg", function()
	require("fzf-lua").live_grep()
end, { desc = "FZF Live Grep" })

vim.keymap.set("n", "<leader>fb", function()
	require("fzf-lua").buffers()
end, { desc = "FZF Buffers" })

vim.keymap.set("n", "<leader>fh", function()
	require("fzf-lua").help_tags()
end, { desc = "FZF Help Tags" })

vim.keymap.set("n", "<leader>fx", function()
	require("fzf-lua").diagnostics_document()
end, { desc = "FZF Diagnostics Document" })

vim.keymap.set("n", "<leader>fX", function()
	require("fzf-lua").diagnostics_workspace()
end, { desc = "FZF Diagnostics Workspace" })

vim.keymap.set("n", "<leader>fk", function()
    require("fzf-lua").keymaps()
end, { desc = "FZF Keymaps" })

vim.keymap.set("n", "<leader>fc", function()
    require("fzf-lua").files({ cwd = vim.fn.stdpath("config"), prompt = 'Config >' })
end, { desc = "FZF Config" })
