-- Styling-related UI options + appearance plugins live here.

-- Global UI flags used elsewhere (e.g. diagnostic signs)
vim.g.have_nerd_font = true

-- Core UI options
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = 'yes'
vim.o.cursorline = true

-- Whitespace visualization
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

return {
  -- Colorscheme
  {
    'folke/tokyonight.nvim',
    priority = 1000, -- load early
    config = function()
      require('tokyonight').setup {
        styles = {
          comments = { italic = true },
        },
      }
      vim.cmd.colorscheme 'tokyonight-moon'
    end,
  },

  -- UI-ish annotations (signs, highlight groups)
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  -- Statusline (and other mini modules kept together; statusline is the styling reason this lives here)
  {
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()

      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },
}

