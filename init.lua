-------------------------------------------------
-- 1️⃣  BASIC OPTIONS
-------------------------------------------------
vim.opt.number = true -- absolute line number on the current line
vim.opt.relativenumber = true -- relative numbers on all other lines
vim.opt.showmode = false -- we’ll use a statusline plugin later
vim.opt.termguicolors = true -- true colour support
vim.opt.expandtab = true -- spaces instead of tabs
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true
vim.opt.clipboard = "unnamedplus"
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-------------------------------------------------
-- Bootstrap Lazy.nvim
-------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-------------------------------------------------
-- 1️⃣  Core settings (options, keymaps, autocmds)
-------------------------------------------------
-- require("config.options")   -- set vim.opt, leader, etc.
require("config.keymaps") -- all <leader> shortcuts
-- require("config.autocmds")  -- any FileType or BufEnter autocmds
require("config.terminal_toggle")
-- require("config.lsp")       -- optional – LSP server setup

-------------------------------------------------
-- 2️⃣  Load plugins via Lazy.nvim
-------------------------------------------------
require("lazy").setup("plugins") -- lazy will look for lua/pluguins/*.lua
