return {
	{
		"romgrk/barbar.nvim",
		dependencies = {
			"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
			"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
		},
		init = function()
			vim.g.barbar_auto_setup = false
		end,
		opts = {
			-- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
			animation = false,
			auto_hide = false,
			tabpages = true,
			clickable = true,
			preset = "powerline",
			-- hl = "MarkviewPalette0Fg",
			icons = {
				filetype = { custom_colors = true },
				separator = { left = "", right = "" },
				separator_at_end = false,
				inactive = { separator = { left = "", right = "" } },
			},
			-- insert_at_start = true,
			-- …etc.
		},

		config = function(_, opts)
			require("barbar").setup(opts)

			-- start barbar config
			-- next/prev buffer
			vim.keymap.set("n", "<S-l>", "<Cmd>BufferNext<CR>")
			vim.keymap.set("n", "<S-h>", "<Cmd>BufferPrevious<CR>")

			-- close buffer
			vim.keymap.set("n", "<leader>q", "<Cmd>BufferClose<CR>")
			vim.keymap.set("n", "<leader>we", "<Cmd>BufferClose<CR>")
			vim.keymap.set({ "n", "t" }, "<C-t>q", "<CMD>:BufferClose!<CR>", {})
			-- end barbar config
		end,

		version = "^1.0.0", -- optional: only update when a new 1.x version is released
	},
}
