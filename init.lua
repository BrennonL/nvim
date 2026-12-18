return require("packer").startup(function(use)
    use 'wbthomason/packer.nvim'    
    vim.cmd [[packadd packer.nvim]]
    vim.cmd("set shiftwidth=4")
    
    vim.g.mapleader = " "
    vim.g.maplocalleader = " "
    -- vim.opt.relativenumber = true
    vim.opt.number = true
    vim.opt.showcmd = true
    vim.cmd("set autoindent")
    vim.keymap.set("n", "<leader>h", "nohlsearch<CR>")
end)

