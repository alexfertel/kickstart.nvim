return {
  {
    'saecki/crates.nvim',
    tag = 'v0.4.0',
    event = { 'BufRead Cargo.toml' },
    config = function(_, opts)
      local crates = require 'crates'
      crates.setup(opts)

      local function setup_buffer(bufnr)
        require('cmp').setup.buffer {
          sources = { { name = 'crates' } },
        }

        local mopt = { silent = true, buffer = bufnr }

        vim.keymap.set('n', '<leader>ct', crates.toggle, mopt)
        vim.keymap.set('n', '<leader>cr', crates.reload, mopt)
        vim.keymap.set('n', '<leader>cv', crates.show_versions_popup, mopt)
        vim.keymap.set('n', '<leader>cf', crates.show_features_popup, mopt)
        vim.keymap.set('n', '<leader>cd', crates.show_dependencies_popup, mopt)
        vim.keymap.set('n', '<leader>cu', crates.update_crate, mopt)
        vim.keymap.set('v', '<leader>cu', crates.update_crates, mopt)
        vim.keymap.set('n', '<leader>ca', crates.update_all_crates, mopt)
        vim.keymap.set('n', '<leader>cU', crates.upgrade_crate, mopt)
        vim.keymap.set('v', '<leader>cU', crates.upgrade_crates, mopt)
        vim.keymap.set('n', '<leader>cA', crates.upgrade_all_crates, mopt)
        vim.keymap.set('n', '<leader>ce', crates.expand_plain_crate_to_inline_table, mopt)
        vim.keymap.set('n', '<leader>cE', crates.extract_crate_into_table, mopt)
        vim.keymap.set('n', '<leader>cH', crates.open_homepage, mopt)
        vim.keymap.set('n', '<leader>cR', crates.open_repository, mopt)
        vim.keymap.set('n', '<leader>cD', crates.open_documentation, mopt)
        vim.keymap.set('n', '<leader>cC', crates.open_crates_io, mopt)

        local function show_documentation()
          local filetype = vim.bo.filetype
          if vim.tbl_contains({ 'vim', 'help' }, filetype) then
            vim.cmd('h ' .. vim.fn.expand '<cword>')
          elseif vim.tbl_contains({ 'man' }, filetype) then
            vim.cmd('Man ' .. vim.fn.expand '<cword>')
          elseif vim.fn.expand '%:t' == 'Cargo.toml' and require('crates').popup_available() then
            require('crates').show_popup()
          else
            vim.lsp.buf.hover()
          end
        end

        vim.keymap.set('n', 'K', show_documentation, { silent = true, buffer = bufnr, desc = 'Show documentation' })
        crates.show()
      end

      local group = vim.api.nvim_create_augroup('custom-crates-buffer', { clear = true })
      vim.api.nvim_create_autocmd('BufEnter', {
        group = group,
        pattern = 'Cargo.toml',
        callback = function(args)
          setup_buffer(args.buf)
        end,
      })

      setup_buffer(vim.api.nvim_get_current_buf())
    end,
  },
}
