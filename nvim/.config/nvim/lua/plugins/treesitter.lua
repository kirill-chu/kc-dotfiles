return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup{
      ensure_installed = {"bash", "java", "lua","markdown", "python", "yaml"},
      highligth = { enabled = true },
      indent = { enabled = true },
    }
  end
}
