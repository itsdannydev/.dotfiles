-- Themes that <leader>th switches between. The first one loads at startup
local themes = { 'tokyodark', 'nightfly', 'onedark' }

return {
  'bluz71/vim-nightfly-colors',
  name = 'nightfly',
  dependencies = {
    'tiagovla/tokyodark.nvim',
    'olimorris/onedarkpro.nvim', -- themes: onedark, onedark_vivid, onedark_dark
  },
  lazy = false, -- Load this plugin immediately at startup
  priority = 1000,
  config = function()
    local current = 1
    local transparent = true -- (default: true)

    -- Load the current theme with the current transparency
    local function apply()
      vim.g.nightflyTransparent = transparent
      package.loaded['nightfly'] = nil -- nightfly only reads the setting when it's first loaded
      require('tokyodark').setup {
        transparent_background = transparent,
        custom_highlights = {
          NeoTreeGitModified = { fg = '#D7A65F' }, -- yellow
          NeoTreeGitAdded = { fg = '#95C561' }, -- green
          NeoTreeGitStaged = { fg = '#95C561' },
        },
      }
      require('onedarkpro').setup { options = { transparency = transparent } }
      vim.cmd.colorscheme(themes[current])
    end
    apply()

    -- Switch to the next theme
    vim.keymap.set('n', '<leader>th', function()
      current = current % #themes + 1
      apply()
    end, { noremap = true, silent = true })

    -- Toggle transparent background
    vim.keymap.set('n', '<leader>trans', function()
      transparent = not transparent
      apply()
    end, { noremap = true, silent = true })
  end
}
