local unpack_fn = table.unpack or unpack

return {
  ruff = {},
  solidity_ls_nomicfoundation = {},
  cssls = {},
  tailwindcss = {},
  taplo = {},
  ts_ls = {
    handlers = { ['textDocument/formatting'] = function() end },
    settings = {
      typescript = {
        format = {
          convertTabsToSpaces = true,
          tabSize = 2,
          indentSize = 2,
        },
      },
      javascript = {
        format = {
          convertTabsToSpaces = true,
          tabSize = 2,
          indentSize = 2,
        },
      },
    },
  },
  rust_analyzer = {
    settings = {
      ['rust-analyzer'] = {
        cargo = { features = 'all' },
        imports = { granularity = 'One' },
        inlayHints = {
          bindingModeHints = { enable = true },
          chainingHints = { enable = true },
          closingBraceHints = { enable = true },
          closureCaptureHints = { enable = false },
          closureReturnTypeHints = { enable = false },
          closureStyle = 'impl_fn',
          discriminantHints = { enable = 'always' },
          expressionAdjustmentHints = { enable = 'always', mode = 'prefix', hideOutsideUnsafe = true },
          implicitDrops = { enable = false },
          lifetimeEllisionHints = { enable = 'always', useParameterNames = false },
          maxLength = 25,
          parameterHints = { enable = false },
          rangeExclusiveHints = { enable = false },
          reborrowHints = { enable = 'never' },
          renderColons = true,
          typeHints = { enable = true, hideClosureInitialization = false, hideNamedConstructor = false },
        },
      },
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        runtime = { version = 'LuaJIT' },
        workspace = {
          checkThirdParty = false,
          library = {
            '${3rd}/luv/library',
            unpack_fn(vim.api.nvim_get_runtime_file('', true)),
          },
        },
        completion = { callSnippet = 'Replace' },
      },
    },
  },
}
