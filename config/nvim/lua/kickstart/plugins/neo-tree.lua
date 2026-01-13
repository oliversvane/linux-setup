return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
  },
  opts = {
    enable_git_status = true,
    enable_diagnostics = true,

    default_component_configs = {
      git_status = {
        symbols = {
          added = '',
          modified = '',
          deleted = '󰆴',
          renamed = '󰑕',
          untracked = '',
          ignored = '',
          unstaged = '⎌',
          staged = '',
          conflict = '',
        },
      },
    },

    filesystem = {
      filtered_items = {
	      visible = true, -- show hidden files
	      hide_dotfiles = false,
      },
      window = {
        mappings = {
          ['\\'] = 'close_window',
        },
      },
    },
  },

  config = function(_, opts)
    require('neo-tree').setup(opts)

    vim.api.nvim_create_autocmd({ 'BufWritePost', 'BufEnter' }, {
      callback = function()
        require('neo-tree.sources.manager').refresh 'git_status'
      end,
    })
  end,
}
