local function clear_markview_bg()
	for name in pairs(vim.api.nvim_get_hl(0, { link = true })) do
		if name:match("^Markview") then
			vim.api.nvim_set_hl(0, name, {
				bg = "NONE",
				update = true,
			})
		end
	end
end

return {
	"OXY2DEV/markview.nvim",
	lazy = false,
	priority = -100,
	opts = {
		preview = {
			modes = { "n", "no", "c" },
			hybrid_modes = { "n" },
		},
	},

	config = function(_, opts)
		require("markview").setup(opts)

		clear_markview_bg()

		vim.api.nvim_create_autocmd({ "ColorScheme", "FileType" }, {
			callback = clear_markview_bg,
		})

		vim.keymap.set("n", "<leader>m", "<CMD>Markview toggle<CR>", {
			desc = "Toggle Markview",
		})
	end,
}
