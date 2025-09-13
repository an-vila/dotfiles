return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    enabled = true,
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    config = function()
      local noice = require("noice")
      noice.setup({
        cmdline = {
          enabled = true,
          view = "cmdline_popup",
          format = {
            cmdline = { pattern = "", lang = "vim" },
            help = { pattern = "^:%s*he?l?p?%s+", icon = " 󰮦 :" },
            search_down = { kind = "search", pattern = "^/", icon = "/", lang = "regex" },
            search_up = { kind = "search", pattern = "^%?", icon = "/", lang = "regex" },
            filter = { pattern = "^:%s*!", icon = " $ :", lang = "bash" },
            lua = {
              pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" },
              icon = "  :",
              lang = "lua",
            },
            input = { view = "cmdline_input", icon = " 󰥻 :" },
          },
        },
        views = {
          popupmenu = {
            relative = "editor",
            position = { row = 8, col = "50%" },
            -- Sin winhighlight personalizado para respetar FloatBorder/NormalFloat del tema
          },
          mini = {
            size = {
              width = "auto",
              height = "auto",
              max_height = 15,
            },
            position = {
              row = -2,      -- esquina inferior
              col = "100%",  -- derecha
            },
          },
        },
        lsp = {
          progress = {
            enabled = true,
            view = "mini",        -- progreso LSP en mini (abajo-derecha, compacto)
            throttle = 1000 / 60, -- refresco más ágil
          },
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true, -- requiere hrsh7th/nvim-cmp
          },
          signature = {
            auto_open = { enabled = false },
          },
        },
        routes = {
          -- Enviar todas las notificaciones a la vista "mini"
          { filter = { event = "notify" }, view = "mini" },

          -- Mostrar el mensaje de guardado ("written") como mini-popup
          { filter = { event = "msg_show", kind = "", find = "written" }, view = "mini" },

          -- Silenciar ruido común de msg_show
          {
            filter = {
              event = "msg_show",
              any = {
                { find = "%d+L, %d+B" },
                { find = "; after #%d+" },
                { find = "; before #%d+" },
                { find = "%d fewer lines" },
                { find = "%d more lines" },
              },
            },
            opts = { skip = true },
          },
        },
        messages = {
          enabled = true, -- permitir ruteo de msg_show (se silencian con routes arriba)
        },
        health = {
          checker = true,
        },
        popupmenu = {
          enabled = true,
        },
        signature = {
          enabled = true,
        },
      })
    end,
  },
}
