return {
  'bluz71/vim-nightfly-colors',
  name = 'nightfly',
  lazy = false, -- Load this plugin immediately at startup
  priority = 1000,
  config = function()
    vim.g.nightflyTransparent = true -- must be set before loading the theme
    vim.cmd.colorscheme 'nightfly'

    -- Toggle transparent background
    vim.keymap.set('n', '<leader>trans', function()
      vim.g.nightflyTransparent = not vim.g.nightflyTransparent
      vim.cmd.colorscheme 'nightfly'
    end, { noremap = true, silent = true })
  end
}


