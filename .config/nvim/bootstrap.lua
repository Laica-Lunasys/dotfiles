-- Run after `Lazy! sync` in headless mode: wait for the treesitter parsers and Mason tools that LazyVim
-- installs asynchronously, and exit non-zero if any of them failed.
local timeout = 10 * 60 * 1000
local failed = {}

-- The callback form keeps the refresh bounded by our timeout; the blocking form waits forever on network failures.
local mr = require("mason-registry")
local refreshed
mr.refresh(function(ok)
  refreshed = ok
end)
if not vim.wait(timeout, function()
  return refreshed ~= nil
end, 200) or not refreshed then
  failed[#failed + 1] = "mason:registry"
else
  local tools = vim.list_extend({}, LazyVim.opts("mason.nvim").ensure_installed or {})
  -- Parsers are built with the tree-sitter CLI, which LazyVim installs through Mason when it is not on PATH.
  if vim.fn.executable("tree-sitter") == 0 then
    tools[#tools + 1] = "tree-sitter-cli"
  end
  local missing = {}
  local seen = {}
  for _, t in ipairs(tools) do
    local ok, p = pcall(mr.get_package, t)
    if not ok then
      failed[#failed + 1] = "mason:" .. t .. " (unknown package)"
    elseif not p:is_installed() and not seen[t] then
      seen[t] = true
      missing[#missing + 1] = p
    end
  end

  -- LazyVim starts these installs from its own registry refresh callback; give it the chance to,
  -- so we don't call install() on a package it is about to install.
  -- NOTE: fixed grace period, LazyVim's refresh finishing later than this would hit "already installing" there.
  vim.wait(10000, function()
    for _, p in ipairs(missing) do
      if p:is_installing() then
        return true
      end
    end
    return #missing == 0
  end, 200)

  local pending = #missing
  for _, p in ipairs(missing) do
    local function done(ok)
      pending = pending - 1
      if not ok then
        failed[#failed + 1] = "mason:" .. p.name
      end
    end
    if p:is_installing() then
      p:once("install:success", function()
        done(true)
      end)
      p:once("install:failed", function()
        done(false)
      end)
    elseif p:is_installed() then
      done(true)
    else
      -- Not started, or it already failed before this script ran: install it here to get the result.
      p:install(nil, done)
    end
  end
  if not vim.wait(timeout, function()
    return pending == 0
  end, 500) then
    for _, p in ipairs(missing) do
      if p:is_installing() then
        failed[#failed + 1] = "mason:" .. p.name .. " (timeout)"
      end
    end
  end
end

-- After Mason, so the tree-sitter CLI is in place before any parser is built.
local langs = LazyVim.opts("nvim-treesitter").ensure_installed or {}
require("nvim-treesitter").install(langs, { summary = true }):wait(timeout)
local installed = LazyVim.treesitter.get_installed(true)
for _, l in ipairs(langs) do
  if not installed[l] then
    failed[#failed + 1] = "treesitter:" .. l
  end
end

if #failed > 0 then
  io.stderr:write("bootstrap failed: " .. table.concat(failed, ", ") .. "\n")
  io.stderr:write("see " .. vim.fn.stdpath("log") .. "/mason.log and :TSLog\n")
  vim.cmd("cq")
end
