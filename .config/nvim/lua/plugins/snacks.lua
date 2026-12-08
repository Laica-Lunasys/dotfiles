return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        mode = "tabs",
      },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = string.format("NVIM v%s", vim.version()),
        },
      },
      picker = {
        sources = {
          explorer = {
            win = { list = { keys = { ["t"] = "tab", ["<CR>"] = "open_keep_modified", ["l"] = "open_keep_modified" } } },
            -- explorer's setup overwrites "confirm", so this needs its own name
            actions = {
              -- open files in a new tab instead of replacing a buffer with unsaved changes
              open_keep_modified = function(picker, item, action)
                if item and not item.dir and vim.bo[vim.api.nvim_win_get_buf(picker.main)].modified then
                  return picker:action("tab")
                end
                require("snacks.explorer.actions").actions.confirm(picker, item, action)
              end,
            },
          },
        },
      },
      indent = {
        enabled = true,
        -- the default link (NonText) has no color under monokai-pro and renders white
        indent = { char = "", hl = "Whitespace" },
        animate = { enabled = false },
      },
      scroll = { enabled = false },
    },
  },
}
