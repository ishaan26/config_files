---@type LazySpec
return {
  "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    transparent_background = true,
    styles = {
      comments = { "italic" },
      keywords = { "italic" },
      types = { "bold" },
    },
  },
}
