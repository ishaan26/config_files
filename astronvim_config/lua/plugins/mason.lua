-- Customize Mason

---@type LazySpec
return {
  -- use mason-tool-installer for automatically installing Mason packages
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      -- Make sure to use the names found in `:Mason`
      ensure_installed = {
        -- formatters and linters
        "stylua",
        "prettier",
        "nixfmt",
        "shfmt",
        "shellcheck",
        "statix",
        "black",
        "isort",

        -- language servers handled outside the language packs
        "rust-analyzer",
        "svelte-language-server",
        "tailwindcss-language-server",
        "css-lsp",

        -- debuggers
        "debugpy",
        "codelldb",

        -- other tooling
        "tree-sitter-cli",
      },
    },
  },
}
