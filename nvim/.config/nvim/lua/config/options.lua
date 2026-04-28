-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

local opt = vim.opt

opt.mouse = "nv"
opt.clipboard = "unnamedplus"
opt.swapfile = false
opt.undofile = true
opt.undodir = vim.fn.stdpath "state" .. "/undo"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.ignorecase = true
opt.smartcase = true
opt.updatetime = 200
opt.timeout = true
opt.timeoutlen = 300
opt.redrawtime = 1500
opt.inccommand = "nosplit"
opt.breakindent = true
opt.breakindentopt = ""
opt.linebreak = true
opt.showmode = false
opt.showcmd = false
opt.cmdheight = 0
opt.signcolumn = "auto"
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldenable = false
opt.foldlevel = 99
opt.wrap = false
opt.termguicolors = true
opt.guicursor = "a:nozero-blinkon0"
opt.spelllang = "en_us"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.list = true
opt.listchars = "tab:│ ,trail:·,nbsp:+,extends:→,precedes:←"
opt.fillchars = "eob: "
opt.pumheight = 10
opt.conceallevel = 0
opt.completeopt = { "menu", "menuone", "noselect" }
opt.shortmess:append { c = true, W = true, A = true, I = true }
opt.iskeyword:append "-"
opt.iskeyword:remove "+"
opt.formatoptions = vim.opt.formatoptions - "cro" -- remove comment continuation
opt.suffixes:remove ".cc,.cpp,.cxx,.hpp,.hxx,.hh" -- don't remove C++ headers
opt.sessionoptions = {
  "buffers",
  "curdir",
  "tabpages",
  "winsize",
  "help",
  "globals",
}