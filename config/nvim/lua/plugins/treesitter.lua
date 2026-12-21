return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				-- твои языки
				"c",
				"cpp",
				"go",
				"gomod",
				"gosum",
				"gowork",
				"bash",
				"rust",
				"ron",
				-- сборка
				"make",
				"cmake",
				-- инъекции: подсветка внутри строк и комментариев
				"printf",
				"regex",
				"doxygen",
				"comment",
				-- служебные
				"lua",
				"vim",
				"vimdoc",
				"query",
				"markdown",
				"markdown_inline",
				"diff",
				"json",
				"yaml",
				"toml",
				"gitcommit",
				"git_config",
				"gitignore",
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					-- включаем подсветку, если для типа файла есть парсер
					if pcall(vim.treesitter.start, args.buf) then
						-- отступы через treesitter (экспериментально)
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})

			-- фолды по treesitter (по умолчанию всё развёрнуто)
			vim.opt.foldmethod = "expr"
			vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.opt.foldlevelstart = 99
		end,
	},
}
