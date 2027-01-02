-- Don't load the system-wide Vim files added by Arch
vim.opt.runtimepath:remove({ '/usr/share/vim/vimfiles', '/usr/share/vim/vimfiles/after' })

-- Vim's old default theme
vim.cmd.colorscheme('vim')

-- Keep swap files and ShaDa in RAM
local run = vim.env.XDG_RUNTIME_DIR
if run then
  local dir = run .. '/nvim-private'
  vim.fn.mkdir(dir .. '/swap', 'p', '0700')
  vim.opt.directory = dir .. '/swap//'
  vim.opt.shadafile = dir .. '/main.shada'
else
  vim.opt.swapfile = false
  vim.opt.shadafile = 'NONE'
end

-- Use LF for new files, but still detect CRLF files
vim.opt.fileformats = { 'unix', 'dos' }

-- Show the file encoding and format at the end of the status line
vim.o.statusline = vim.o.statusline
  .. ' %{&fileencoding ==# "" ? &encoding : &fileencoding}%{&bomb ? " BOM" : ""} [%{&fileformat}]'

-- Space as the leader for all the shortcuts of my extension (must come before the mappings)
vim.g.mapleader = ' '
vim.keymap.set('n', '<leader>p', '<Plug>(Projects)')
vim.keymap.set('n', '<leader>f', '<Plug>(FuzzyFiles)')
