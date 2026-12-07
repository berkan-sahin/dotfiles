local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("vim-options")
-- Neovim < 0.12 uses nvim-treesitter `master`, so it gets its own lockfile
local lockfile = vim.fn.has("nvim-0.12") == 1 and "lazy-lock.json" or "lazy-lock-legacy.json"
require("lazy").setup("plugins", { lockfile = vim.fn.stdpath("config") .. "/" .. lockfile })
