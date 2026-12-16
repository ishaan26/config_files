-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- Configuration table of features provided by AstroLSP
    features = {
      codelens = true, -- enable/disable codelens refresh on start
      inlay_hints = false, -- enable/disable inlay hints on start (toggle with <Leader>uh / <Leader>uH)
      semantic_tokens = true, -- enable/disable semantic token highlighting
    },
    -- Customize LSP formatting options
    formatting = {
      format_on_save = {
        enabled = true,
        allow_filetypes = {},
        ignore_filetypes = {},
      },
      -- Formatters registered through none-ls own these filetypes; disable competing LSP formatters.
      disabled = {
        "bashls",
        "jsonls",
        "lua_ls",
        "nixd",
        "vtsls",
      },
      timeout_ms = 2000,
    },
    -- Customize language server configuration passed to `vim.lsp.config`
    config = {
      lua_ls = {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            telemetry = { enable = false },
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
            hint = { enable = true, arrayIndex = "Disable" },
          },
        },
      },
      nixd = {
        settings = {
          nixd = {
            formatting = { command = { "nixfmt" } },
          },
        },
      },
    },
  },
}
