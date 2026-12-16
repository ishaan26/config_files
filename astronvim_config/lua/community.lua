-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",

  -----------------
  -- Language Packs
  -----------------
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.rust" },
  { import = "astrocommunity.pack.nix" },
  { import = "astrocommunity.pack.python" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.tailwindcss" },
  { import = "astrocommunity.pack.svelte" },
  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.pack.yaml" },
  { import = "astrocommunity.pack.toml" },
  { import = "astrocommunity.pack.markdown" },

  -----------------
  -- UI / UX
  -----------------
  -- Breadcrumb winbar
  { import = "astrocommunity.bars-and-lines.dropbar-nvim" },
  -- Rainbow delimiters (v7 already ships snacks.indent for indentation guides)
  { import = "astrocommunity.editing-support.rainbow-delimiters-nvim" },
  -- Toggleable transparent backgrounds
  { import = "astrocommunity.color.transparent-nvim" },

  -----------------
  -- Colorschemes
  -----------------
  -- blink.cmp and noice are no longer needed from AstroCommunity: v7 ships blink.cmp
  -- and snacks notifier/cmdline integration out of the box.
  { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.colorscheme.everforest" },
  { import = "astrocommunity.colorscheme.eldritch-nvim" },
  { import = "astrocommunity.colorscheme.kanagawa-nvim" },
  { import = "astrocommunity.colorscheme.monokai-pro-nvim" },
  { import = "astrocommunity.colorscheme.onedarkpro-nvim" },
  { import = "astrocommunity.colorscheme.sonokai" },
  -- Persist the active colorscheme across sessions
  { import = "astrocommunity.recipes.cache-colorscheme" },
}
