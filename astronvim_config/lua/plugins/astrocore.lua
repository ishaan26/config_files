-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 512, lines = 20000 }, -- limits for disabling heavy features on large files
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      float = { border = "rounded", source = "if_many" },
    },
    -- vim options can be configured here
    options = {
      opt = {
        tabstop = 4,
        shiftwidth = 0, -- follow tabstop
        expandtab = true,
        wrap = false,
        scrolloff = 8,
        sidescrolloff = 8,
        swapfile = false,
        undofile = true,
        cursorline = true,
        signcolumn = "yes",
        number = true,
        relativenumber = true,
        splitright = true,
        splitbelow = true,
        termguicolors = true,
        timeoutlen = 400,
      },
      g = {
        markdown_recommended_style = 0,
      },
    },
    -- Autocommands for ergonomics that belong to the core editor
    autocmds = {
      markdown_settings = {
        {
          event = "FileType",
          pattern = { "markdown", "markdown_inline", "quarto" },
          desc = "Markdown-friendly editing options",
          callback = function()
            vim.opt_local.wrap = true
            vim.opt_local.linebreak = true
            vim.opt_local.spell = true
            vim.opt_local.conceallevel = 2
          end,
        },
      },
      gitcommit_settings = {
        {
          event = "FileType",
          pattern = "gitcommit",
          desc = "Wrap and spell-check git commit messages",
          callback = function()
            vim.opt_local.wrap = true
            vim.opt_local.spell = true
          end,
        },
      },
      yank_highlight = {
        {
          event = "TextYankPost",
          desc = "Briefly highlight yanked text",
          callback = function() vim.hl.on_yank { timeout = 150 } end,
        },
      },
      equalize_splits = {
        {
          event = "VimResized",
          desc = "Keep splits equal on terminal resize",
          callback = function() vim.cmd "tabdo wincmd =" end,
        },
      },
      restore_cursor = {
        {
          event = "BufReadPost",
          desc = "Restore last cursor position",
          callback = function(args)
            local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
            local line_count = vim.api.nvim_buf_line_count(args.buf)
            if mark[1] > 0 and mark[1] <= line_count then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
          end,
        },
      },
    },
    -- Session management powered by Resession
    sessions = {
      autosave = { last = true, cwd = true },
      ignore = {
        dirs = {},
        filetypes = { "gitcommit", "gitrebase", "snacks_dashboard" },
        buftypes = { "nofile" },
      },
    },
  },
}
