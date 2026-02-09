vim.opt.cmdheight = 4

vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

vim.opt.matchpairs:append { '<:>', '「:」', '『:』', '【:】', '“:”', '‘:’', '《:》' }
vim.opt.linebreak = true
vim.opt.showbreak = '↪'
vim.opt.fileformats = { 'unix', 'dos' }

vim.opt.wildignore:append { '*.o', '*.obj', '*.bin', '*.dll', '*.exe' }
vim.opt.wildignore:append { '*/.git/*', '*/.svn/*', '*/__pycache__/*', '*/build/**' }
vim.opt.wildignore:append { '*.jpg', '*.png', '*.jpeg', '*.bmp', '*.gif', '*.tiff', '*.svg', '*.ico' }
vim.opt.wildignore:append { '*.pyc' }
vim.opt.wildignore:append { '*.DS_Store' }
vim.opt.wildignore:append { '*.aux', '*.bbl', '*.blg', '*.brf', '*.fls', '*.fdb_latexmk', '*.synctex.gz', '*.xdv' }
vim.opt.wildignorecase = true

vim.opt.confirm = true
vim.opt.visualbell = true
vim.opt.history = 500
vim.opt.completeopt = { 'menuone', 'noselect' }
vim.opt.shiftround = true
vim.opt.backspace = { 'indent', 'eol', 'start' }
vim.opt.complete:remove { 'i' }
vim.opt.nrformats:remove { 'octal' }

vim.opt.numberwidth = 4
vim.opt.colorcolumn = '80'
vim.cmd.hi 'ColorColumn ctermbg=0 guibg=lightgrey'
vim.opt.showcmd = true

vim.filetype.add {
  extension = {
    mdx = 'markdown',
  },
}

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.showmode = false

vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.inccommand = 'split'
vim.opt.cursorline = true
vim.opt.scrolloff = 10
