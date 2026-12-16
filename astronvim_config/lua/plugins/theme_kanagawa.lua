---@type LazySpec
return {
  "rebelot/kanagawa.nvim",
  opts = {
    undercurl = true,
    commentStyle = { italic = true },
    keywordStyle = { italic = true },
    statementStyle = { bold = true },
    transparent = true,
    dimInactive = false,
    terminalColors = true,
    theme = "wave", -- "wave", "dragon", "lotus"
    colors = {
      theme = {
        all = {
          ui = { bg_gutter = "none" },
        },
      },
    },
  },
}
