vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim.git",
	"https://github.com/folke/tokyonight.nvim.git",
	"https://github.com/kyoh86/momiji.git",
	"https://github.com/szymonwilczek/arete.nvim.git",
	"https://github.com/rehd2/godottheme.nvim.git",
})

require("kanagawa").setup({})

vim.schedule(function()
	-- Intentamos cargar el archivo generado por Telescope
	local ok, _ = pcall(require, "colorscheme")

	-- Si falla (porque el archivo no existe o el tema no está instalado)
	if not ok then
		-- Cargamos un tema seguro que viene por defecto en Neovim
		pcall(vim.cmd.colorscheme, "habamax")
	end
end)
