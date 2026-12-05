vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim.git",
	"https://github.com/folke/tokyonight.nvim.git",
	"https://github.com/rehd2/godottheme.nvim.git",
	"https://github.com/Aejkatappaja/cendre.git",
	"https://github.com/rohan-pckg/tango-themes.git",
	"https://github.com/hitaishi2222/imli-nvim.git",
	"https://github.com/xiantang/darcula-dark.nvim.git",
	"https://github.com/sainnhe/sonokai.git",
})

require("kanagawa").setup({
	transparent = true,
	colors = {
		theme = {
			all = {
				ui = {
					bg_gutter = "none",
				},
			},
		},
	},
})
vim.schedule(function()
	local ok, _ = pcall(require, "colorscheme")

	if not ok then
		pcall(vim.cmd.colorscheme, "habamax")
	end
end)
