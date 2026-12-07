-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Explorer
vim.keymap.set("", "<C-e>", function()
  Snacks.explorer({ cwd = vim.uv.cwd() })
end)

-- LSP
vim.keymap.set("", "<C-]>", vim.lsp.buf.code_action, bufopts)
vim.keymap.set("i", "<C-]>", vim.lsp.buf.code_action, bufopts)
vim.keymap.set("", "<C-f>", vim.lsp.buf.format, bufopts)
vim.keymap.set("i", "<C-f>", vim.lsp.buf.format, bufopts)

-- Comment toggle
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
  vim.keymap.set("n", key, "gcc", { remap = true, desc = "Toggle comment" })
  vim.keymap.set("x", key, "gc", { remap = true, desc = "Toggle comment" })
  vim.keymap.set("i", key, "<C-o>gcc", { remap = true, desc = "Toggle comment" })
end
