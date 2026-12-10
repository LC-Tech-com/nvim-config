-- Neovim entry point
-- Ubuntu | Neovim 0.11+

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load options and keymaps
require("config.options")
require("config.keymaps")

-- Bootstrap lazy.nvim if available; install it on first launch if Git is installed.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local git = vim.fn.executable("git") == 1

  if git then
    local out = vim.fn.system({
      "git", "clone", "--filter=blob:none",
      "https://github.com/folke/lazy.nvim.git",
      "--branch=stable",
      lazypath,
    })

    if vim.v.shell_error ~= 0 then
      vim.notify(
        "Could not install lazy.nvim:\n" .. out,
        vim.log.levels.ERROR
      )
      return
    end
  else
    vim.notify(
      "Git is required to install lazy.nvim. Install it, then restart Neovim.",
      vim.log.levels.WARN
    )
    return
  end
end

vim.opt.rtp:prepend(lazypath)

-- Load plugin specifications from lua/plugins/
require("lazy").setup("plugins", {
  checker = {
    enabled = false,
  },
  change_detection = {
    notify = false,
  },
})
