-- Customize None-ls sources

---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    -- Require inside opts so the plugin is already on the runtime path.
    local null_ls = require "null-ls"
    opts.sources = require("astrocore").list_insert_unique(opts.sources or {}, {
      -- Formatters (matched with astrolsp.formatting.disabled)
      null_ls.builtins.formatting.stylua,
      null_ls.builtins.formatting.prettier,
      null_ls.builtins.formatting.nixfmt,
      null_ls.builtins.formatting.shfmt,
      null_ls.builtins.formatting.black,
      null_ls.builtins.formatting.isort,

      -- Linters
      null_ls.builtins.diagnostics.shellcheck,
    })
  end,
}
