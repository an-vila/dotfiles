return {
	-- 	"luckasRanarison/tailwind-tools.nvim",
	-- {
	-- 	name = "tailwind-tools",
	-- 	build = ":UpdateRemotePlugins",
	-- 	dependencies = {
	-- 		"nvim-treesitter/nvim-treesitter",
	-- 		"nvim-telescope/telescope.nvim", -- optional
	-- 		"neovim/nvim-lspconfig", -- optional
	-- 	},
	-- 	opts = {},
	-- },
	-- {
	-- 	"roobert/tailwindcss-colorizer-cmp.nvim",
	-- 	{
	-- 		"NvChad/nvim-colorizer.lua",
	-- 		dependencies = { "nvim-treesitter/nvim-treesitter" },
	-- 		opts = {},
	-- 		config = function()
	-- 			local nvchadcolorizer = require("colorizer")
	-- 			local tailwindcolorizer = require("tailwindcss-colorizer-cmp")
	--
	-- 			nvchadcolorizer.setup({
	-- 				user_default_options = {
	-- 					tailwind = true,
	-- 				},
	-- 				filetypes = { "html", "css", "javascript", "typescript", "jsx", "tsx", "vue", "svelte" },
	-- 			})
	--
	-- 			tailwindcolorizer.setup({
	-- 				color_square_width = 2,
	-- 			})
	--
	-- 			vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	-- 				callback = function()
	-- 					vim.cmd("ColorizerAttachToBuffer")
	-- 				end,
	-- 			})
	-- 		end,
	-- 	},
	-- },
	{
		"brenoprata10/nvim-highlight-colors",
		event = "VeryLazy",
		opts = {
			render = "background",
			enable_tailwind = true,
		},
	},
}
