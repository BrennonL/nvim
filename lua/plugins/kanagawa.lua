return {
  "rebelot/kanagawa.nvim",
  config=function()
    require("kanagawa").setup({
      compile=true -- Make sure to run :KanagawaComplile each time make changes
    })
    vim.cmd("colorscheme kanagawa")
  end,
  build=function ()
    vim.cmd("KanagawaCompile")
  end
}