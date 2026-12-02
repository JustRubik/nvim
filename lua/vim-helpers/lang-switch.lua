local M = {}

function M.setup()
  if vim.uv.os_uname().sysname == "Linux" then
    local last_layout = "keyboard-us" -- English is default

    local function get_fcitx_layout()
      local f = io.popen("fcitx5-remote -n")
      if f ~= nil then
        local result = f:read("*all")
        f:close()
        if result then
          return result:gsub("%s+", "")
        end
      end
      return "keyboard-us" -- fallback English
    end

    local function set_fcitx_layout(layout)
      os.execute("fcitx5-remote -s " .. layout)
    end

    local group = vim.api.nvim_create_augroup("LangSwitch", { clear = true })

    vim.api.nvim_create_autocmd("InsertLeave", {
      group = group,
      callback = function()
        last_layout = get_fcitx_layout()
        set_fcitx_layout("keyboard-us") -- change to English
      end,
    })

    vim.api.nvim_create_autocmd("InsertEnter", {
      group = group,
      callback = function()
        set_fcitx_layout(last_layout)
      end,
    })

    vim.api.nvim_create_autocmd("FocusGained", {
      group = group,
      callback = function()
        if vim.fn.mode() == "i" then
          set_fcitx_layout(last_layout)
        else
          set_fcitx_layout("keyboard-us")
        end
      end,
    })
  end
end

return M
