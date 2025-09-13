return {
    "rcarriga/nvim-notify",
    opts = {
        timeout = 3000,
        max_height = function()
            return math.floor(vim.o.lines * 0.75)
        end,
        max_width = function()
            return math.floor(vim.o.columns * 0.75)
        end,
        top_down = true, -- true = esquina superior derecha
        render = "minimal",
        stages = "static",
        -- Agregar bordes redondeados
        on_open = function(win)
            vim.api.nvim_win_set_config(win, {
                border = "rounded"
            })
        end,
    },
}
