return {
  { 'psliwka/vim-smoothie', lazy = false },
  { 'tpope/vim-surround', lazy = false },
  { 'tpope/vim-repeat', lazy = false },
  { 'tpope/vim-unimpaired', lazy = false },
  'APZelos/blamer.nvim',
  { 'wellle/targets.vim', lazy = false },
  {
    url = 'https://codeberg.org/andyg/leap.nvim',
    config = function()
      vim.keymap.set({ 'n', 'x', 'o' }, 's', '<Plug>(leap-forward-to)')
      vim.keymap.set({ 'n', 'x', 'o' }, 'S', '<Plug>(leap-backward-to)')
      vim.keymap.set({ 'n', 'x', 'o' }, 'gs', '<Plug>(leap-from-window)')
    end,
  },
}
