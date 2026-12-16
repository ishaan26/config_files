local vivid_colors = {
  blue = "#61afef",
  gray = "#5c6370",
  white = "#abb2bf",
}

---@type LazySpec
return {
  "olimorris/onedarkpro.nvim",
  opts = {
    options = {
      highlight_inactive_windows = true,
      transparency = true,
    },
    highlights = {
      Comment = { italic = true, fg = vivid_colors.gray },
      Directory = { bold = true },
      ErrorMsg = { italic = true, bold = true },
      ["@variable"] = { fg = vivid_colors.white },
      NormalFloat = { bg = "NONE" },
      FloatBorder = { bg = "NONE", fg = vivid_colors.gray },
      NeoTreeRootFolder = { fg = vivid_colors.blue },
      NeoTreeDirectoryIcon = { fg = vivid_colors.blue },
      CursorLineNr = { fg = vivid_colors.blue },
    },
    styles = {
      keywords = "italic",
    },
  },
}
