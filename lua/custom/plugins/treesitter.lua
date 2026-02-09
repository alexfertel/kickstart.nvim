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
      local enabled_languages = {}
      for _, language in ipairs(languages) do
        enabled_languages[language] = true
      end

      vim.api.nvim_create_autocmd('FileType', {
        pattern = '*',
        callback = function(args)
          local filetype = vim.bo[args.buf].filetype
          if filetype == '' then
            return
          end

          local language = vim.treesitter.language.get_lang(filetype) or filetype
          if not enabled_languages[language] then
            return
          end

          pcall(vim.treesitter.start, args.buf, language)
        end,
      })
    end,
  },
}
