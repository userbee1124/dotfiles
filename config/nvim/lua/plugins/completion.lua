return {
  {
    "saghen/blink.cmp",
    version = "1.*",   -- тянет готовый бинарник fuzzy-matcher, компилировать не нужно
    event = "InsertEnter",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      -- Enter принимает, <C-space> открывает, <C-n>/<C-p> и стрелки выбирают,
      -- <Tab>/<S-Tab> прыгают по полям сниппета
      keymap = { preset = "enter" },

      appearance = { nerd_font_variant = "mono" },

      completion = {
        list = { selection = { preselect = true, auto_insert = false } },
        ghost_text = { enabled = true },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        menu = {
          border = "rounded",
          draw = {
            -- подсветка текста пунктов через treesitter (больше цветов)
            treesitter = { "lsp" },
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "kind" },
            },
          },
        },
      },

      signature = { enabled = true, window = { border = "rounded" } },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
    opts_extend = { "sources.default" },
  },
}
