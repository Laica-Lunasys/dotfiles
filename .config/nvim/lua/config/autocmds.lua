-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Keep the explorer sidebar open/closed across tabs
vim.api.nvim_create_autocmd("TabEnter", {
  callback = function()
    vim.schedule(function()
      local p = Snacks.picker.get({ source = "explorer", tab = false })[1]
      if not p or p:on_current_tab() then
        return
      end
      p:close()
      Snacks.explorer({ cwd = vim.uv.cwd(), focus = false })
    end)
  end,
})
