-- Better highlighting and indentation: reads the actual structure of the code instead of using regex
-- Needs tree-sitter-cli to build the languages (Arch: sudo pacman -S tree-sitter-cli)

-- Languages to install. Already installed ones are skipped at startup
local languages = {
    'bash',
    'c', 'cpp', 'python', 'java', 'rust', 'go', 'sql',
    'html', 'css', 'javascript', 'typescript', 'tsx',
    'lua', 'luadoc',
    'markdown', 'markdown_inline',
    'vim', 'vimdoc',
    'regex',
    'dockerfile',
    'json', 'toml', 'yaml',
    'gitignore',
}

return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    build = ':TSUpdate',
    lazy = false,
    config = function()
        if vim.fn.executable('tree-sitter') == 1 then
            require('nvim-treesitter').install(languages)
        else
            vim.schedule(function()
                vim.notify('tree-sitter-cli is not installed, so new languages cannot be added', vim.log.levels.WARN)
            end)
        end

        -- The plugin only installs languages, highlighting and indentation are turned on per file
        vim.api.nvim_create_autocmd('FileType', {
            callback = function(args)
                -- fails if there is no parser for this filetype: keep Neovim's normal highlighting then
                if not pcall(vim.treesitter.start, args.buf) then return end

                local lang = vim.treesitter.language.get_lang(args.match)
                -- html keeps Neovim's own indentation: it follows the line above, while treesitter's goes by
                -- nesting depth and jumps too far in files that don't indent every level by 4 spaces
                if lang and lang ~= 'html' and vim.treesitter.query.get(lang, 'indents') then
                    -- scheduled, so Neovim's own filetype settings don't overwrite it
                    vim.schedule(function()
                        if vim.api.nvim_buf_is_valid(args.buf) then
                            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                        end
                    end)
                end
            end,
        })
    end
}
