local lualine = require("lualine_require").lazy_require({
  utils = "lualine.utils.utils",
})

local M = require("lualine.component"):extend()

function M:init(options)
  M.super.init(self, options)

  M.status = {}

  vim.api.nvim_create_autocmd({ "BufEnter" }, { callback = M.refresh })
  vim.uv.new_timer():start(0, 1000, vim.schedule_wrap(M.refresh))
end

function M:update_status()
  return M.status[LazyVim.root.get()] or ""
end

function M:refresh()
  vim.async.run(function()
    local function async_system(cmd, opts)
      return vim.async.pawait(3, vim.system, cmd, opts)
    end

    local status = ""

    local opts = { text = true, cwd = LazyVim.root.get() }
    local ok, result = async_system({ "git", "rev-parse", "--is-inside-work-tree" }, opts)

    if ok and result.code == 0 and result.stdout:gsub("[\r\n]+$", "") == "true" then
      ok, result = async_system({ "git", "symbolic-ref", "--short", "HEAD" }, opts)

      if ok and result.code == 0 then
        status = result.stdout
      else
        ok, result = async_system({ "git", "rev-parse", "--short", "HEAD" }, opts)

        if ok and result.code == 0 then
          status = result.stdout
        end
      end
    end

    M.status[opts.cwd] = lualine.utils.stl_escape(status:gsub("[\r\n]+$", ""))
  end)
end

return M
