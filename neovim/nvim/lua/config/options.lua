-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Configure Python provider to use virtual environment
vim.g.python3_host_prog = vim.fn.expand("~/.neovim-python/bin/python")
