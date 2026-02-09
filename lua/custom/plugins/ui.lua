return {
  {
    'EdenEast/nightfox.nvim',
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
      vim.o.background = 'light'
      vim.cmd.colorscheme 'dawnfox'
    end,
  },
}
