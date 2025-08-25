return {
  -- Tema rose-pine
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    config = function()
      require("rose-pine").setup({
        variant = "moon", -- auto, main, moon, or dawn
        dark_variant = "moon", -- main, moon, or dawn
        dim_inactive_windows = false,
        extend_background_behind_borders = false, -- Importante para transparencia

        enable = {
          terminal = true,
          legacy_highlights = true,
          migrations = true,
        },

        styles = {
          bold = true,
          italic = true,
          transparency = false, -- Habilita transparencia
        },

        groups = {
          border = "muted",
          link = "iris",
          panel = "surface",
          error = "love",
          hint = "iris",
          info = "foam",
          note = "pine",
          todo = "rose",
          warn = "gold",
        },

        highlight_groups = {
          -- Configuraciones específicas para transparencia
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          Pmenu = { bg = "none" },
          PmenuSel = { bg = "none" },
        },
      })
    end,
  },

  -- Tema bamboo
  {
    "ribru17/bamboo.nvim",
    priority = 1000,
    opts = {},
  },
  -- Tema kanagawa
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    opts = {
      transparent = false,
    },
  },
  -- Tema Tokyonight
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = false,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  -- Tema Black Metal
  {
    "metalelf0/black-metal-theme-neovim",
    lazy = false,
    priority = 1000,
    config = function()
      require("black-metal").setup({
        -- Configuraciones importantes para evitar problemas
        theme = "bathory", -- o el que prefieras
        variant = "dark",
        transparent = false,
        term_colors = true,
      })
    end,
  },
  -- Tema Cyberdream
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
    },
  },
  -- Tema Solarized Osaka
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
    },
  },
  -- Configuración de LazyVim para escoger el tema por defecto
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight-night", -- Cambia aquí el tema por defecto si quieres
    },
  },
}
