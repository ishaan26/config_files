local rust_lsp = function(client) return client.name == "rust_analyzer" end

---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      mappings = {
        n = {
          -- Code actions (rust-analyzer grouped)
          ["<Leader>ra"] = {
            function() vim.cmd.RustLsp "codeAction" end,
            desc = "Rust code actions",
            cond = rust_lsp,
          },
          -- Run / test / debug targets
          ["<Leader>rr"] = {
            function() vim.cmd.RustLsp "runnables" end,
            desc = "Rust runnables",
            cond = rust_lsp,
          },
          ["<Leader>rt"] = {
            function() vim.cmd.RustLsp "testables" end,
            desc = "Rust testables",
            cond = rust_lsp,
          },
          ["<Leader>rd"] = {
            function() vim.cmd.RustLsp "debuggables" end,
            desc = "Rust debuggables",
            cond = rust_lsp,
          },
          -- Explain the diagnostic under the cursor
          ["<Leader>re"] = {
            function() vim.cmd.RustLsp "explainError" end,
            desc = "Rust explain error",
            cond = rust_lsp,
          },
          -- Cargo / docs
          ["<Leader>rc"] = {
            function() vim.cmd.RustLsp "openCargo" end,
            desc = "Rust open Cargo.toml",
            cond = rust_lsp,
          },
          ["<Leader>ro"] = {
            function() vim.cmd.RustLsp "openDocs" end,
            desc = "Rust open docs.rs",
            cond = rust_lsp,
          },
        },
      },
    },
  },
}
