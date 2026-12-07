vim.scriptencoding = "utf-8"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.title = true
vim.opt.number = true
vim.opt.mouse = "a"

-- Enable search highlight
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Auto reload
vim.bo.autoread = true

-- Disable autoformat
vim.b.autoformat = false
vim.g.autoformat = false

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Disabled for WSL2 (wslg)
if os.getenv("WSL_DISTRO_NAME") then
  vim.g.clipboard = {
    name = "wsl-clipboard",
    copy = {
      ["+"] = "wslcopy",
      ["*"] = "wslcopy",
    },
    paste = {
      ["+"] = "wslpaste",
      ["*"] = "wslpaste",
    },
    cache_enabled = 1,
  }
end
