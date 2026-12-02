local M = {}

function M.setup()
	if vim.uv.os_uname().sysname ~= "Linux" then
		return
	end

	vim.api.nvim_create_autocmd("InsertLeave", {
		callback = function()
			vim.system({"fcitx5-remote", "-c"})
		end,
	})
end

return M
