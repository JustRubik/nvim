-- pull lazy vim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- install plugins and options
require("vim-options")
-- require("vim-helpers")
-- require("help-floating")
-- require("floating-term")
require("lazy").setup("plugins")
--local uname = vim.loop.os_uname()
--require("lazy").setup("plugins", lazy_opts)
--require("snipets")

local helper_dir = vim.fn.stdpath("config") .. "/lua/vim-helpers"

for _, file in ipairs(vim.fn.glob(helper_dir .. "/*.lua", false, true)) do
    local module = "vim-helpers." .. vim.fn.fnamemodify(file, ":t:r")
    require(module).setup()
end
