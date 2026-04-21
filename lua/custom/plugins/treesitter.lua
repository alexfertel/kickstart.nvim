return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      local languages = {
        'bash',
        'c',
        'cpp',
        'css',
        'diff',
        'html',
        'javascript',
        'json',
        'lua',
        'markdown',
        'markdown_inline',
        'python',
        'rust',
        'scss',
        'toml',
        'tsx',
        'typescript',
        'vim',
        'vue',
        'yaml',
      }

      require('nvim-treesitter.configs').setup {
        ensure_installed = languages,
        sync_install = false,
        auto_install = true,
        highlight = {
          enable = true,
        },
      }
    end,
  },
}
