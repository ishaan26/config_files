-- Customize Treesitter
-- --------------------
-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@param opts AstroCoreOpts
  opts = function(_, opts)
    local astrocore = require "astrocore"
    opts.treesitter = opts.treesitter or {}
    opts.treesitter.highlight = true -- enable/disable treesitter based highlighting
    opts.treesitter.indent = true -- enable/disable treesitter based indentation
    opts.treesitter.auto_install = true -- enable/disable automatic installation of detected languages
    -- Community packs contribute parsers through `opts_extend`; deduplicate the
    -- concatenated list and add our common languages.
    local parsers = astrocore.unique_list(opts.treesitter.ensure_installed or {})
    opts.treesitter.ensure_installed = astrocore.list_insert_unique(parsers, {
      "bash",
      "c",
      "css",
      "diff",
      "dockerfile",
      "gitcommit",
      "html",
      "javascript",
      "jsdoc",
      "json",
      "lua",
      "luap",
      "markdown",
      "markdown_inline",
      "nix",
      "python",
      "query",
      "regex",
      "rust",
      "scss",
      "svelte",
      "toml",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "yaml",
    })
  end,
}
