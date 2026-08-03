vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    {
        src = "https://github.com/nvim-telescope/telescope.nvim",
        branch = "master"
    },

    {
        src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
        build = "make"
    },
    "https://github.com/andrew-george/telescope-themes",

    "https://github.com/echasnovski/mini.nvim",
})

local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")

local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")

telescope.setup({
    defaults = {
        path_display = { "smart" },
        mappings = {
            i = {
                ["<C-k>"] = actions.move_selection_previous,
                ["<C-j>"] = actions.move_selection_next,
            },
        },
    },
extensions = {
        themes = {
            enable_previewer = true,
            enable_live_preview = true,
            persist = {
                enabled = true,
                path = vim.fn.stdpath("config") .. "/lua/colorscheme.lua",
            },
        },
    },
})

pcall(telescope.load_extension, "fzf")
pcall(telescope.load_extension, "themes")

vim.keymap.set("n", "<leader>th", "<cmd>Telescope themes<CR>", 
    { noremap = true, silent = true, desc = "Theme Switcher" })

