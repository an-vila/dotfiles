vim.api.nvim_create_autocmd({"VimEnter", "ColorScheme"}, {
  callback = function()
    local bg = vim.api.nvim_get_hl(0, {name = "Normal"}).bg
    if bg then
      local color = string.format("#%06x", bg)
      vim.api.nvim_command(string.format("silent !echo -ne '\\e]11;%s\\007'", color))
    end
  end
})
