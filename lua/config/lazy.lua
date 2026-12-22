-- If lazy.nvim isn't installed then download it
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git", 
    "clone",
    "--filter=blob.none",
    "branch=stable",
    lazyrepo,
    lazypath
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo(
      {
        { "Failed to load lazy.nvim", "ErrorMsg" },
        { out, "WarningMsg" },
        { "\nPress any key to exit..." }
      },
      true,
      {}
    )
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.cmd("set shiftwidth=4")

vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.showcmd = true
vim.cmd("set autoindent")
vim.keymap.set("n", "<leader>h", "nohlsearch<CR>")

require("lazy").setup({

  spec = {
    { import = "rebelot/kanagawa.nvim" } --! Add my plugins here
  },
  install = {colorscheme = {"kanaqawa"}},
  checker = {enabled = true}
})
