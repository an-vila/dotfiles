vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/creativenull/efmls-configs-nvim",
	{
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("1.*"),
	},
	"https://github.com/L3MON4D3/LuaSnip",
	"https://www.github.com/neovim/nvim-lspconfig",
})

-- ============================================================================
-- GESTOR DE PAQUETES (Mason)
-- ============================================================================
require("mason").setup({
	github = {
		download_url_template = "https://github.com/%s/releases/download/%s/%s",
	},
	ui = {
		check_outdated_packages_on_open = true,
	},
})

require("mason-tool-installer").setup({
	ensure_installed = {
		-- Servidores LSP
		"lua-language-server",
		"basedpyright",
		"ruff",
		"bash-language-server",
		"vtsls",
		"gopls",
		"clangd",
		"emmet-language-server",
		"efm",
		"html-lsp",
		"css-lsp",
		"json-lsp",
		"tailwindcss-language-server",
		"astro-language-server",

		-- Linters y Formateadores de Python, Lua, C++ y Go
		"selene",
		"stylua",
		"flake8",
		"black",
		"cpplint",
		"clang-format",
		"revive",
		"gofumpt",

		-- Linters y Formateadores Web y Shell
		"prettierd",
		"eslint_d",
		"fixjson",
		"shellcheck",
		"shfmt",
	},

	auto_update = false,
	run_on_start = true,
})

-- ============================================================================
-- INTERFAZ Y DIAGNÓSTICOS (UI)
-- ============================================================================
local diagnostic_signs = {
	Error = " ",
	Warn = " ",
	Hint = "",
	Info = "",
}

vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 4 },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
			[vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
			[vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
			[vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
		},
	},
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "always",
		header = "",
		prefix = "",
		focusable = false,
		style = "minimal",
	},
})

do
	local orig = vim.lsp.util.open_floating_preview
	function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
		opts = opts or {}
		opts.border = opts.border or "rounded"
		return orig(contents, syntax, opts, ...)
	end
end

vim.keymap.set("n", "<leader>q", function()
	vim.diagnostic.setloclist({ open = true })
end, { desc = "Open diagnostic list" })

vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- ============================================================================
-- AUTOCOMPLETADO (Blink.cmp & LuaSnip)
-- ============================================================================
require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<C-Space>"] = { "show", "hide" },
		["<CR>"] = {
			function(cmp)
				local col = vim.fn.col(".") - 1
				local prev_char = vim.fn.getline("."):sub(col, col)
				local ft = vim.bo.filetype
				local is_css = (ft == "css" or ft == "scss" or ft == "less")

				if is_css and prev_char == "{" then
					return false
				end

				if cmp.is_visible() then
					return cmp.accept()
				end
			end,
			"fallback",
		},
		["<C-j>"] = { "select_next", "fallback" },
		["<C-k>"] = { "select_prev", "fallback" },
		["<C-n>"] = { "select_next", "fallback" },
		["<C-p>"] = { "select_prev", "fallback" },
		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	},
	appearance = { nerd_font_variant = "mono" },
	completion = {
		menu = { auto_show = true },
		list = {
			selection = {
				preselect = true,
				auto_insert = false,
			},
		},
	},
	sources = { default = { "lsp", "path", "buffer", "snippets" } },
	snippets = {
		expand = function(snippet)
			require("luasnip").lsp_expand(snippet)
		end,
	},
	fuzzy = {
		implementation = "prefer_rust",
		prebuilt_binaries = { download = true },
	},
})

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- ============================================================================
-- ATAJOS DE TECLADO LSP (Se activan al adjuntar un servidor)
-- ============================================================================
local lsp_augroup = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

local function lsp_on_attach(ev)
	local client = vim.lsp.get_client_by_id(ev.data.client_id)
	if not client then
		return
	end

	local bufnr = ev.buf
	local opts = { noremap = true, silent = true, buffer = bufnr }

	vim.keymap.set("n", "<leader>gD", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

	vim.keymap.set("n", "<leader>D", function()
		vim.diagnostic.open_float({ scope = "line" })
	end, opts)
	vim.keymap.set("n", "<leader>d", function()
		vim.diagnostic.open_float({ scope = "cursor" })
	end, opts)
	vim.keymap.set("n", "<leader>nd", function()
		vim.diagnostic.jump({ count = 1 })
	end, opts)
	vim.keymap.set("n", "<leader>pd", function()
		vim.diagnostic.jump({ count = -1 })
	end, opts)

	vim.keymap.set("n", "<leader>gd", function()
		require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
	end, opts)
	vim.keymap.set("n", "<leader>fd", function()
		require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
	end, opts)
	vim.keymap.set("n", "<leader>fr", function()
		require("fzf-lua").lsp_references()
	end, opts)
	vim.keymap.set("n", "<leader>ft", function()
		require("fzf-lua").lsp_typedefs()
	end, opts)
	vim.keymap.set("n", "<leader>fs", function()
		require("fzf-lua").lsp_document_symbols()
	end, opts)
	vim.keymap.set("n", "<leader>fw", function()
		require("fzf-lua").lsp_workspace_symbols()
	end, opts)
	vim.keymap.set("n", "<leader>fi", function()
		require("fzf-lua").lsp_implementations()
	end, opts)

	vim.keymap.set("n", "<leader>gS", function()
		vim.cmd("vsplit")
		vim.lsp.buf.definition()
	end, opts)

	if client:supports_method("textDocument/codeAction", bufnr) then
		vim.keymap.set("n", "<leader>oi", function()
			vim.lsp.buf.code_action({
				context = { only = { "source.organizeImports" }, diagnostics = {} },
				apply = true,
				bufnr = bufnr,
			})
			vim.defer_fn(function()
				vim.lsp.buf.format({ bufnr = bufnr })
			end, 50)
		end, opts)
	end
end

vim.api.nvim_create_autocmd("LspAttach", { group = lsp_augroup, callback = lsp_on_attach })

-- ============================================================================
-- CONFIGURACIÓN DE SERVIDORES INDIVIDUALES
-- ============================================================================
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			telemetry = { enable = false },
		},
	},
})
vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "basic",
			},
		},
	},
})
vim.lsp.config("ruff", {})
vim.lsp.config("bashls", {})
vim.lsp.config("vtsls", {
	root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
	settings = {
		javascript = {
			suggest = { completeFunctionCalls = true },
			updateImportsOnFileMove = { enabled = "always" },
			implicitProjectConfig = {
				checkJs = true,
				target = "ESNext",
				module = "ESNext",
			},
		},
	},
})
vim.lsp.config("gopls", {})
vim.lsp.config("clangd", {})
vim.lsp.config("emmet_language_server", {})
vim.lsp.config("astro", {
	cmd = { "astro-ls", "--stdio" },
	filetypes = { "astro" },
	root_markers = { "package.json", "astro.config.mjs", "astro.config.ts" },
	init_options = {
		typescript = {
			tsdk = vim.fn.trim(vim.fn.system("npm root -g")) .. "/typescript/lib",
		},
	},
})
vim.lsp.config("html", {})
vim.lsp.config("cssls", {})

vim.lsp.config("tailwindcss", {
	cmd = { "tailwindcss-language-server", "--stdio" },

	filetypes = {
		"html",
		"css",
		"javascript",
		"javascriptreact", -- .jsx
		"typescript",
		"typescriptreact", -- .tsx
		"vue",
		"svelte",
		"astro",
		"markdown",
	},

	root_markers = {
		"package.json",
		".git",
		"tailwind.config.js",
		"tailwind.config.ts",
		"postcss.config.js",
	},
})

-- ============================================================================
-- LINTERS Y FORMATEADORES (EFM)
-- ============================================================================
do
	local selene = require("efmls-configs.linters.selene")
	local stylua = require("efmls-configs.formatters.stylua")
	local flake8 = require("efmls-configs.linters.flake8")
	local black = require("efmls-configs.formatters.black")
	local prettier_d = require("efmls-configs.formatters.prettier_d")
	local eslint_d = require("efmls-configs.linters.eslint_d")
	local fixjson = require("efmls-configs.formatters.fixjson")
	local shellcheck = require("efmls-configs.linters.shellcheck")
	local shfmt = require("efmls-configs.formatters.shfmt")
	local cpplint = require("efmls-configs.linters.cpplint")
	local clangfmt = require("efmls-configs.formatters.clang_format")
	--local go_revive = require("efmls-configs.linters.go_revive")
	--local gofumpt = require("efmls-configs.formatters.gofumpt")

	vim.lsp.config("efm", {
		filetypes = {
			"c",
			"cpp",
			"css",
			"go",
			"html",
			"javascript",
			"javascriptreact",
			"json",
			"jsonc",
			"lua",
			"markdown",
			"python",
			"sh",
			"typescript",
			"typescriptreact",
			"vue",
			"svelte",
		},
		init_options = { documentFormatting = true },
		settings = {
			languages = {
				c = { clangfmt, cpplint },
				go = { gofumpt, go_revive },
				cpp = { clangfmt, cpplint },
				css = { prettier_d },
				html = { prettier_d },
				javascript = { eslint_d, prettier_d },
				javascriptreact = { eslint_d, prettier_d },
				json = { eslint_d, fixjson },
				jsonc = { eslint_d, fixjson },
				lua = { selene, stylua },
				markdown = { prettier_d },
				python = { flake8, black },
				sh = { shellcheck, shfmt },
				typescript = { eslint_d, prettier_d },
				typescriptreact = { eslint_d, prettier_d },
				vue = { eslint_d, prettier_d },
				svelte = { eslint_d, prettier_d },
			},
		},
	})
end

-- ============================================================================
-- INICIAR SERVIDORES
-- ============================================================================
vim.lsp.enable({
	"lua_ls",
	"basedpyright",
	"ruff",
	"bashls",
	"vtsls",
	--"gopls",
	"clangd",
	"efm",
	"emmet_language_server",
	"html",
	"cssls",
	"tailwindcss",
	"astro",
})

-- ============================================================================
-- COMANDOS INFO
-- ============================================================================

vim.api.nvim_create_user_command("LspStatus", function()
	local clients = vim.lsp.get_clients({ bufnr = 0 })
	if #clients == 0 then
		vim.notify("No hay ningún servidor LSP activo en este archivo", vim.log.levels.WARN)
		return
	end

	local client_names = {}
	for _, client in ipairs(clients) do
		table.insert(client_names, "󰄭  " .. client.name)
	end

	vim.notify("Servidores activos: " .. table.concat(client_names, ", "), vim.log.levels.INFO, {
		title = "LSP Status",
	})
end, {})
