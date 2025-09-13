return {
	"hrsh7th/nvim-cmp",
	event = "InsertEnter",
	branch = "main", -- fix for deprecated functions coming in nvim 0.13
	dependencies = {
		"hrsh7th/cmp-buffer", -- source for text in buffer
		"hrsh7th/cmp-path", -- source for file system paths
		"f3fora/cmp-spell",
		{
			"L3MON4D3/LuaSnip",
			-- follow latest release.
			version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
			-- install jsregexp (optional!).
			build = "make install_jsregexp",
		},
		"saadparwaiz1/cmp_luasnip", -- autocompletion
		"rafamadriz/friendly-snippets", -- snippets
		"nvim-treesitter/nvim-treesitter",
		"onsails/lspkind.nvim", -- vs-code pictograms
		"roobert/tailwindcss-colorizer-cmp.nvim",
	},
	config = function()
		local cmp = require("cmp")
		-- local luasnip = require("luasnip")
		local has_luasnip, luasnip = pcall(require, "luasnip")
		local lspkind = require("lspkind")
		local colorizer = require("tailwindcss-colorizer-cmp").formatter

		require("luasnip").config.set_config({
			history = false,
			region_check_events = "InsertEnter",
			delete_check_events = "TextChanged,InsertLeave",
			updateevents = "TextChanged,TextChangedI",
		})

		require("luasnip.loaders.from_vscode").lazy_load()
		local rhs = function(keys)
			return vim.api.nvim_replace_termcodes(keys, true, true, true)
		end

		local lsp_kinds = {
			Class = " ",
			Color = " ",
			Constant = " ",
			Constructor = " ",
			Enum = " ",
			EnumMember = " ",
			Event = " ",
			Field = " ",
			File = " ",
			Folder = " ",
			Function = " ",
			Interface = " ",
			Keyword = " ",
			Method = " ",
			Module = " ",
			Operator = " ",
			Property = " ",
			Reference = " ",
			Snippet = " ",
			Struct = " ",
			Text = " ",
			TypeParameter = " ",
			Unit = " ",
			Value = " ",
			Variable = " ",
		}

		vim.api.nvim_set_hl(0, "CmpBorder", {
			fg = "#6272a4",
			bg = "NONE",
		})
		vim.api.nvim_set_hl(0, "CmpDocBorder", {
			fg = "#6272a4",
			bg = "NONE",
		})

		cmp.setup({
			experimental = {
				ghost_text = false,
			},
			completion = {
				completeopt = "menu,menuone,noinsert",
			},
			window = {
				completion = {
					border = "rounded",
					winhighlight = "Normal:Normal,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None",
				},
				documentation = {
					border = "rounded",
					winhighlight = "Normal:Normal,FloatBorder:CmpDocBorder,CursorLine:PmenuSel,Search:None",
				},
			},
			snippet = {
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end,
			},
			sources = cmp.config.sources({
				{ name = "nvim_lsp" }, -- LSP primero (más inteligente)
				{ name = "luasnip" }, -- Snippets
				{ name = "lazydev" },
				{ name = "buffer" }, -- Buffer actual
				{ name = "path" }, -- Rutas de archivos
				{ name = "tailwindcss-colorizer-cmp" },
				{
					name = "spell",
					option = {
						enable_in_context = function()
							local ft = vim.bo.filetype
							return ft == "markdown" or ft == "text"
						end,
					},
				},
			}),

			mapping = cmp.mapping.preset.insert({
				-- Navegación básica
				["<C-j>"] = cmp.mapping.select_next_item(),
				["<C-k>"] = cmp.mapping.select_prev_item(),
				["<C-n>"] = cmp.mapping.select_next_item(),
				["<C-p>"] = cmp.mapping.select_prev_item(),
				["<Down>"] = cmp.mapping.select_next_item(),
				["<Up>"] = cmp.mapping.select_prev_item(),

				-- Scrolling en docs
				["<C-b>"] = cmp.mapping.scroll_docs(-4),
				["<C-f>"] = cmp.mapping.scroll_docs(4),
				["<C-d>"] = cmp.mapping.close_docs(),

				["<C-Space>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.confirm({ select = true })
					else
						cmp.complete()
					end
				end),

				-- Enter para aceptar
				["<CR>"] = cmp.mapping.confirm({ select = false }),

				-- ESC para cancelar
				["<C-e>"] = cmp.mapping.abort(),

				["<Tab>"] = cmp.mapping(function(fallback)
					-- Solo saltar si estamos DENTRO de un snippet activo
					if luasnip.in_snippet() and luasnip.locally_jumpable(1) then
						luasnip.jump(1)
					else
						fallback() -- Comportamiento normal de Tab
					end
				end, { "i", "s" }),

				["<S-Tab>"] = cmp.mapping(function(fallback)
					if luasnip.in_snippet() and luasnip.locally_jumpable(-1) then
						luasnip.jump(-1)
					else
						fallback()
					end
				end, { "i", "s" }),
			}),

			formatting = {
				format = function(entry, vim_item)
					-- Iconos personalizados
					vim_item.kind = string.format("%s %s", lsp_kinds[vim_item.kind] or "", vim_item.kind)

					-- Etiquetas de fuente
					vim_item.menu = ({
						buffer = "[Buffer]",
						nvim_lsp = "[LSP]",
						luasnip = "[LuaSnip]",
						nvim_lua = "[Lua]",
						latex_symbols = "[LaTeX]",
					})[entry.source.name]

					-- Aplicar lspkind
					vim_item = lspkind.cmp_format({
						maxwidth = 25,
						ellipsis_char = "...",
					})(entry, vim_item)

					-- Colorizer para Tailwind
					if entry.source.name == "nvim_lsp" then
						vim_item = colorizer(entry, vim_item)
					end

					return vim_item
				end,
			},
		})
	end,
}
