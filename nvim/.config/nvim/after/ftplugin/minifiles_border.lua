vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesWindowOpen',
  callback = function(args)
    local win = args.data.win_id
    local cfg = vim.api.nvim_win_get_config(win)
    cfg.border = 'rounded'   -- estilos válidos: 'none','single','double','rounded','solid','shadow'
    vim.api.nvim_win_set_config(win, cfg)
  end,
})
