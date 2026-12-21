return {
  -- форматирование при сохранении
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>f",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        go = { "goimports", "gofumpt" },
        sh = { "shfmt" },
        bash = { "shfmt" },
        lua = { "stylua" },
        -- остальное: если формата нет, используется LSP
      },
      format_on_save = {
        timeout_ms = 1000,
        lsp_format = "fallback",
      },
      formatters = {
        shfmt = { prepend_args = { "-i", "4" } },  -- отступ 4 пробела в bash
      },
    },
  },

  -- автозакрытие скобок и кавычек
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,   -- учитывает Treesitter: не лезет в строки и комментарии
      fast_wrap = {},    -- <M-e> оборачивает следующее слово в скобки
    },
  },

  -- ys/ds/cs: обернуть, удалить, заменить окружение (кавычки, скобки, теги)
  {
    "echasnovski/mini.surround",
    event = "VeryLazy",
    opts = {},
  },

  -- расширенные текстовые объекты: аргументы функции (a), вызов (f), кавычки (q)
  {
    "echasnovski/mini.ai",
    event = "VeryLazy",
    opts = {},
  },

  -- автоопределение табов/пробелов по содержимому файла
  { "tpope/vim-sleuth", event = { "BufReadPre", "BufNewFile" } },
}
