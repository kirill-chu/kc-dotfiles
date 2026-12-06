return{
  "luukvbaal/nnn.nvim",
  config = function()

    -- Generating unique paths for current Neovim instance
    local fifo_path = vim.fn.tempname() .. ".fifo"
    -- Using nvim PID for tmux socket (-L)
    local tmux_socket = "nvim-nnn-" .. vim.fn.getpid()

    require("nnn").setup({
      explorer = {
        fullscreen = false,
      },
      picker = {
        cmd = string.format(
          "env NNN_FIFO=%s tmux -L %s new-session nnn -Pp",
          fifo_path,
          tmux_socket
        ),
        fullscreen = false,
        style = {border = "rounded"},
        session = "shared"
      },
      auto_open = {
        setup = nil,
        empty = false
      },
      offset = true
    }
    )
    vim.keymap.set("n", "<C-n>", ":NnnExplorer -A<CR>")
    vim.keymap.set("n", "<C-p>", ":NnnPicker -A<CR>")
  end
}
