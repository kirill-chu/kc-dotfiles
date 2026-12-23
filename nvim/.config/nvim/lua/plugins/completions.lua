return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    opts = {
      -- Схема клавиш:
      -- 'default' -> Ctrl+y (принять), Ctrl+n/Ctrl+p (вниз/вверх), Ctrl+Space (открыть)
      -- 'super-tab' -> Tab (принять)
      -- 'enter' -> Enter (принять)
      keymap = { preset = "enter" },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        menu = {
          auto_show = function (ctx)
            if ctx.mode ~= "default" then
              return true
            end
            local ok, node = pcall(vim.treesitter.get_node)
            if ok and node then
              local type = node:type()
              local disabled_types = {
                "commen",
                "line_comment",
                "block_comment",
                "string",
                "string_content",
                "string_start",
                "string_end",
              }
              if vim.tbl_contains(disabled_types, type) then
                return false
              end
            end
            return true
          end,
        },
        documentation = { auto_show = true }, -- Показывать документацию рядом с подсказкой
      },

      sources = {
        default = { "lsp", "path", "snippets" },
        providers = {
          buffer = {
            min_keyword_length = 4,
          },
        },
      },
    },
    opts_extend = { "sources.default" },
  },
}
