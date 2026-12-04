return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",

	config = function()
		local ts = require("nvim-treesitter")

		ts.setup({})

		ts.install({
			"cpp",
			"c",
			"cmake",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"elixir",
			"heex",
			"javascript",
			"html",
			"go",
			"markdown",
			"markdown_inline",
		})

		local parsers = {
			cpp = "cpp",
			c = "c",
			cmake = "cmake",
			lua = "lua",
			vim = "vim",
			help = "vimdoc",
			query = "query",
			elixir = "elixir",
			heex = "heex",
			javascript = "javascript",
			html = "html",
			go = "go",
			markdown = "markdown",
			markdown_inline = "markdown_inline",
		}

		vim.api.nvim_create_autocmd("FileType", {
			pattern = vim.tbl_keys(parsers),
			callback = function(ev)
				vim.treesitter.start(ev.buf, parsers[vim.bo[ev.buf].filetype])

				vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})

		for name in pairs(vim.api.nvim_get_hl(0, { link = true })) do
			if name:match("%.markdown$") or name:match("%.markdown_inline$") then
				vim.api.nvim_set_hl(0, name, {
					bg = "NONE",
					update = true,
				})
			end
		end
	end,
}
