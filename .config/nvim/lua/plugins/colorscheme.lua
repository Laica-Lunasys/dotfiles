return {
  {
    "shatur/neovim-ayu",
    -- the repo name doesn't match its Lua module (`ayu`), so lazy.nvim can't guess it for `opts`
    main = "ayu",
    lazy = true,
    priority = 1000,
    opts = {
      -- a function runs after the palette is generated, so `ayu.colors` can be read here
      overrides = function()
        local c = require("ayu.colors")
        -- ayu-dark's `guide_normal` (#1E222A) is too dark; use `fg_idle` (#565B66) where it is used
        local guide = c.fg_idle
        return {
          Normal = { bg = "None" },
          -- keep NormalFloat filled (Mason etc.); make only the snacks explorer/picker transparent
          SnacksNormal = { link = "Normal" },
          SnacksNormalNC = { link = "Normal" },
          SnacksPicker = { link = "Normal" },
          ColorColumn = { bg = "None" },
          SignColumn = { bg = "None" },
          Folded = { bg = "None" },
          FoldColumn = { bg = "None" },
          CursorColumn = { bg = "None" },
          VertSplit = { bg = "None" },
          LineNr = { fg = guide },
          NonText = { fg = guide },
          CursorLineConceal = { fg = guide, bg = "None" }, -- match the transparent CursorLine
          NvimTreeIndentMarker = { fg = guide },
          CursorLineNr = { fg = "#FFFFFF", bold = true },
          -- ayu's MatchParen has no fg; LazyVim's lualine pretty_path also uses its fg for unsaved files
          MatchParen = { fg = c.func, bold = true, underline = true },
          -- syntax colors aligned with the Zed Ayu Dark theme in ayu.json
          -- (Zed's comment is #abb5be at 55% alpha, which ayu's default comment color already matches)
          Comment = { italic = false },
          Delimiter = { fg = "#A6A5A0" },
          PreProc = { fg = c.fg },
          ["@punctuation.special"] = { fg = c.constant },
          ["@string.escape"] = { fg = "#8C8B88" },
          ["@property"] = { fg = "#5AC1FE" },
          ["@variable.member"] = { fg = "#5AC1FE" },
          ["@module"] = { fg = c.fg },
          ["@tag"] = { fg = "#5AC1FE" },
          ["@tag.attribute"] = { fg = "#5AC1FE" },
          -- ["@markup.heading"] = { fg = c.fg, bold = true },
          Added = { fg = "#AAD84C" },
          Changed = { fg = "#FEB454" },
          Removed = { fg = "#EF7177" },
        }
      end,
    },
  },
  -- {
  --   "loctvl842/monokai-pro.nvim",
  --   lazy = true,
  --   -- NOTE: for avoid this issue: https://github.com/loctvl842/monokai-pro.nvim/issues/177
  --   version = "v2.1.3",
  --   priority = 1000,
  --   opts = {
  --     transparent_background = true,
  --     -- the theme's snacks highlights are applied lazily and skip `override`, so drop them
  --     disabled_plugins = { "folke/snacks.nvim" },
  --     -- transparent_background leaves the snacks explorer/picker backgrounds filled
  --     override = function()
  --       return {
  --         SnacksNormal = { link = "Normal" },
  --         SnacksNormalNC = { link = "Normal" },
  --         SnacksPicker = { link = "Normal" },
  --       }
  --     end,
  --     terminal_colors = true,
  --     devicons = true, -- highlight the icons of `nvim-web-devicons`
  --     filter = "classic", -- classic | octagon | pro | machine | ristretto | spectrum
  --     inc_search = "background", -- underline | background
  --     background_clear = {
  --       -- "float_win",
  --       "toggleterm",
  --       "telescope",
  --       "which-key",
  --       "renamer",
  --       "notify",
  --       "nvim-tree",
  --       "neo-tree",
  --       "bufferline", -- better used if background of `neo-tree` or `nvim-tree` is cleared
  --     }, -- "float_win", "toggleterm", "telescope", "which-key", "renamer", "neo-tree", "nvim-tree", "bufferline"
  --     plugins = {
  --       bufferline = {
  --         underline_selected = false,
  --         underline_visible = false,
  --       },
  --       indent_blankline = {
  --         context_highlight = "default", -- default | pro
  --         context_start_underline = false,
  --       },
  --     },
  --   },
  -- },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "ayu-dark",
    },
  },
}
