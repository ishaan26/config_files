---@type LazySpec
return {
  -- Dashboard: custom header, AstroNvim shortcut keys are kept through deep merge.
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = table.concat({
            "███    ██ ██    ██ ██ ███    ███",
            "████   ██ ██    ██ ██ ████  ████",
            "██ ██  ██ ██    ██ ██ ██ ████ ██",
            "██  ██ ██  ██  ██  ██ ██  ██  ██",
            "██   ████   ████   ██ ██      ██",
          }, "\n"),
        },
      },
      notifier = { timeout = 3000 },
    },
  },

  -- Completion menu polish
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },
      },
      signature = { window = { border = "rounded" } },
    },
  },

  -- File explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      window = { width = 32 },
      filesystem = {
        follow_current_file = { enabled = true },
      },
    },
  },

  -- Diagnostics / quickfix list UI
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = { focus = false },
    keys = {
      { "<Leader>xx", "<Cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Trouble)" },
      { "<Leader>xX", "<Cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics (Trouble)" },
      { "<Leader>xL", "<Cmd>Trouble loclist toggle<CR>", desc = "Location list (Trouble)" },
      { "<Leader>xQ", "<Cmd>Trouble qflist toggle<CR>", desc = "Quickfix list (Trouble)" },
    },
  },

  -- In-buffer Markdown rendering.
  -- Loaded at startup (not on FileType): lazy-loading a FileType plugin makes
  -- lazy.nvim re-fire FileType, which replays b:undo_ftplugin and trips the
  -- stock Markdown ftplugin's `sil! exe "nunmap ..."` commands.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    lazy = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.icons",
    },
    opts = {},
  },
}
