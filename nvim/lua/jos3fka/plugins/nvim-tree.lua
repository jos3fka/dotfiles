return {
	"nvim-tree/nvim-tree.lua",
		version = "*",
		lazy = false,
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1

			-- optionally enable 24-bit colour
			vim.opt.termguicolors = true

			require("nvim-tree").setup({})

			vim.keymap.set('n', '<leader>nt', "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file explorer" } )
			vim.keymap.set('n', '<leader>nf', "<cmd>NvimTreeFindFileToggle<cr>", { desc = "Toggle file explorer on current file" } )
			vim.keymap.set('n', '<leader>nr', "<cmd>NvimTreeRefresh<cr>", { desc = "Toggle file explorer on current file" } )

		end,
}
