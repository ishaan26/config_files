---@type LazySpec
return {
  "loctvl842/monokai-pro.nvim",
  opts = {
    filter = "pro", -- classic | octagon | pro | machine | ristretto | spectrum
    transparent_background = true,
    styles = {
      comment = { italic = true },
      keyword = { italic = true },
      type = { italic = false },
      storageclass = { italic = false },
      structure = { italic = true },
      parameter = { italic = false },
      annotation = { italic = true },
      tag_attribute = { italic = true },
    },
    background_clear = {
      "float_win",
      "toggleterm",
      "telescope",
      "notify",
      "nvim-tree",
      "neo-tree",
      "bufferline",
      "heirline",
    },
  },
}
