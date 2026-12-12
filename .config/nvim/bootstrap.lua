-- Run after `Lazy! sync` in headless mode: wait for the async Mason and treesitter installs
-- started by LazyVim, then exit non-zero if any of them failed.
local timeout = 10 * 60 * 1000
local mr = require("mason-registry")
mr.refresh()
local failed = {}
mr:on("package:install:failed", function(p)
  failed[#failed + 1] = "mason:" .. p.name
end)

local langs = LazyVim.opts("nvim-treesitter").ensure_installed or {}
require("nvim-treesitter").install(langs, { summary = true }):wait(timeout)
local installed = LazyVim.treesitter.get_installed(true)
for _, l in ipairs(langs) do
  if not installed[l] then
    failed[#failed + 1] = "treesitter:" .. l
  end
end

local tools = LazyVim.opts("mason.nvim").ensure_installed or {}
local done = vim.wait(timeout, function()
  for _, t in ipairs(tools) do
    local ok, p = pcall(mr.get_package, t)
    if ok and (p:is_installing() or not (p:is_installed() or vim.tbl_contains(failed, "mason:" .. t))) then
      return false
    end
  end
  return true
end, 500)
for _, t in ipairs(tools) do
  local ok, p = pcall(mr.get_package, t)
  if not (ok and p:is_installed()) and not vim.tbl_contains(failed, "mason:" .. t) then
    failed[#failed + 1] = "mason:" .. t .. (done and "" or " (timeout)")
  end
end

if #failed > 0 then
  io.stderr:write("bootstrap failed: " .. table.concat(failed, ", ") .. "\n")
  vim.cmd("cq")
end
