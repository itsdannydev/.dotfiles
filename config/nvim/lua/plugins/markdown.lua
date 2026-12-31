-- Opens the current file in Inlyne, a separate window that refreshes on save.
-- Press again to close it. It also closes when Neovim quits.
local viewer = nil

local function toggle_viewer()
    if viewer then
        viewer:kill('sigterm')
        viewer = nil
        return
    end
    if vim.fn.executable('inlyne') == 0 then
        vim.notify('inlyne is not installed (AUR: inlyne-bin)', vim.log.levels.WARN)
        return
    end
    local file = vim.api.nvim_buf_get_name(0)
    if vim.fn.filereadable(file) == 0 then
        vim.notify('Save the file first', vim.log.levels.WARN)
        return
    end
    local this
    this = vim.system({ 'inlyne', 'view', file }, { stdout = false, stderr = false }, function()
        -- the window was closed by hand
        if viewer == this then viewer = nil end
    end)
    viewer = this
end

vim.api.nvim_create_autocmd('VimLeavePre', {
    callback = function()
        if viewer then viewer:kill('sigterm') end
    end,
})

-- Shows markdown files styled inside the buffer (plain text in insert mode)
return {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    ft = { 'markdown' },
    opts = {},
    keys = {
        { '<leader>md', '<cmd>RenderMarkdown toggle<cr>', desc = 'Toggle markdown preview' },
        { '<leader>mp', toggle_viewer, ft = 'markdown', desc = 'Toggle markdown window' },
    },
}
