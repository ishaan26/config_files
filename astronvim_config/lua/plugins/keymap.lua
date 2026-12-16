---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        -- first key is the mode
        n = {
          -- Buffers
          ["<Leader>bd"] = {
            function()
              require("astroui.status.heirline").buffer_picker(
                function(bufnr) require("astrocore.buffer").close(bufnr) end
              )
            end,
            desc = "Close buffer from tabline",
          },
          ["<S-l>"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
          ["<S-h>"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
          ["<Leader><Leader>"] = { "<C-^>", desc = "Alternate buffer" },

          -- Quick save/quit
          [";w"] = { "<Cmd>wa<CR>", desc = "Save all" },
          [";q"] = { "<Cmd>q<CR>", desc = "Quit window" },

          -- Clear search highlights (kept off <Leader>n, which is New File in AstroNvim)
          ["<Leader>ux"] = { "<Cmd>noh<CR>", desc = "Clear search highlights" },

          -- Move text up and down
          ["<A-j>"] = { ":m .+1<CR>==", desc = "Move line down" },
          ["<A-k>"] = { ":m .-2<CR>==", desc = "Move line up" },

          -- Insert blank lines without leaving normal mode
          ["gO"] = { ':<C-u>call append(line(".")-1, repeat([""], v:count1))<CR>', desc = "Insert blank line above" },

          -- Theme switcher (live preview, persisted by Themery)
          ["<Leader>k"] = {
            function() vim.cmd.Themery() end,
            desc = "Switch themes",
          },
        },
        x = {
          ["<A-j>"] = { ":m '>+1<CR>gv=gv", desc = "Move selection down" },
          ["<A-k>"] = { ":m '<-2<CR>gv=gv", desc = "Move selection up" },
        },
        t = {
          ["<Esc>"] = { "<C-\\><C-n>", desc = "Exit terminal mode" },
        },
      },
    },
  },
}
