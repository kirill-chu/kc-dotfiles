return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local langs = {
      "cue", "json", "lua", "markdown", "markdown_inline", "yaml",
      "dockerfile", "html", "css", "toml", "bash", "java",
      "javascript", "python"
    }
    require("nvim-treesitter").install(langs)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = langs,
      callback = function()
        vim.treesitter.start()
      end,
    })
  end
}
