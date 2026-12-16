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

    local spell_langs = {
      markdown = true,
      yaml = true,
      lua = true,
      bash = true,
      sh = true,
      javascript = true,
      python = true,
    }

    vim.api.nvim_create_autocmd("FileType", {
      pattern = langs,
      callback = function(ev)
        vim.treesitter.start()

        if ev.match == "python" then
          vim.bo.syntax = "on"
        end

        if spell_langs[ev.match] then
          vim.wo.spell = true
        end
      end,
    })

    vim.keymap.set("n", "<leader>pp", function()
      vim.wo.spell = not vim.wo.spell
      local state = vim.wo.spell and "turn on" or "turn off"
      print("Spelling: " .. state)
    end, {desc = "Switch spelling"})
  end
}
