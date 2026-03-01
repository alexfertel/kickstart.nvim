return {
  {
    'alexfertel/kintsugi.nvim',
    priority = 1000,
    config = function()
      require('kintsugi').setup {
        style = 'flared', -- "dark" | "flared" | "light"
        transparent = false,
      }
      vim.cmd.colorscheme 'kintsugi'
    end,
  },
}
