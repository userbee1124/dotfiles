vim.o.termguicolors = true
vim.o.winborder = "single"   -- прямые рамки у всплывающих окон (Neovim 0.11+)

vim.cmd.colorscheme("wal")

-- автоперекраска при смене обоев (setwall)
local uv = vim.uv or vim.loop
local watcher = uv.new_fs_event()
watcher:start(vim.fn.expand("~/.cache/wal"), {}, vim.schedule_wrap(function(_, fname)
  if fname == "nvim-wal.lua" then
    vim.cmd.colorscheme("wal")
  end
end))

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true   -- важно для цветов, см. ниже
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.clipboard = "unnamedplus"
opt.splitright = true
opt.splitbelow = true
opt.undofile = true
