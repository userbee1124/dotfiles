return {
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false, -- чтобы `nvim .` открывал дерево, а не netrw
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>",   desc = "Toggle file tree" },
      { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file in tree" },
    },
    init = function()
      -- отключаем встроенный netrw
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      view = { width = 32 },
      hijack_cursor = true,
      -- дерево следует за текущим буфером: раскрывает папки и ставит курсор на файл
      update_focused_file = {
        enable = true,
        update_root = false,
      },
      renderer = {
        group_empty = true,                -- a/b/c в одну строку, если папки пустые
        highlight_opened_files = "name",   -- подсвечивать открытые файлы
        highlight_git = "name",
        indent_markers = { enable = true },
      },
      diagnostics = { enable = true },     -- ошибки и предупреждения в дереве
      git = { enable = true, ignore = false },
      filters = { dotfiles = false },
    },
  },
}
