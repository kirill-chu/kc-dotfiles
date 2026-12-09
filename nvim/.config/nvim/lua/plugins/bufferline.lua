return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    -- Helps closing a buffer correctly without close a window
    local function close_buf(bufnum)
      local cur = vim.api.nvim_get_current_buf()
      if cur == bufnum then
        local buffers = vim.tbl_filter(function(b)
          return vim.bo[b].buflisted and vim.bo[b].filetype ~= "nnn"
        end, vim.api.nvim_list_bufs())

        if #buffers > 1 then
          vim.cmd("BufferLineCyclePrev")
        else
          vim.cmd("enew")
        end
      end
      vim.cmd("bdelete! " .. bufnum)
    end

    local function focus_editor()
      if vim.bo.filetype == "nnn" then
        vim.cmd("wincmd l")
      end
    end
    
    -- Move to another split if nn split is active
    require("bufferline").setup({
      options = {
        left_mouse_command = function(bufnum)
          focus_editor()
          vim.cmd("buffer " .. bufnum)
        end,
        close_command = close_buf,
        right_mouse_command = close_buf,
        offsets = {
          {
            filetype = "nnn",
            text = "File Explorer",
            highlight = "Directory",
            separator = true,
          },
        },
      },
    })
    vim.keymap.set("n", "<leader>x", function()
      if vim.bo.filetype ~= "nnn" then
        close_buf(vim.api.nvim_get_current_buf())
      end
    end, { desc = "Close the buffer" })
  end,
}
