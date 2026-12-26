return {
  "iamcco/markdown-preview.nvim",
  enabled = true,
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  -- build = "cd app && npm install",
  build = "cd app && npm install && git checkout -- yarn.lock",
  config = function()
    vim.g.mkdp_filetypes = { "markdown" }
    vim.g.mkdp_auto_close = 1

    vim.cmd([[
      function! OpenMarkdownPreview(url)
        execute "silent ! WEBKIT_DISABLE_DMABUF_RENDERER=1 md-webview.py " . shellescape(a:url) . " >/dev/null 2>&1 &"
      endfunction
    ]])

    vim.g.mkdp_browserfunc = "OpenMarkdownPreview"
  end,
  ft = { "markdown" },
}
