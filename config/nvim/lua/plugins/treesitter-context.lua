return {
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      enable = true,
      max_lines = 3,            -- сколько строк контекста показывать максимум
      min_window_height = 20,   -- не показывать в низких окнах
      multiline_threshold = 1,  -- у многострочных сигнатур показывать одну строку
      trim_scope = "outer",     -- при нехватке места отбрасывать внешние уровни
      mode = "cursor",          -- считать контекст по курсору, а не по верху окна
      separator = nil,          -- например "─", если нужна линия под контекстом
    },
    keys = {
      {
        "<leader>ut",
        "<cmd>TSContext toggle<cr>",
        desc = "Toggle treesitter context",
      },
      {
        "[c",
        function()
          require("treesitter-context").go_to_context(vim.v.count1)
        end,
        desc = "Jump to context (upwards)",
      },
    },
  },
}
