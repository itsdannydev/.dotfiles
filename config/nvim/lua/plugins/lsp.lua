-- Language support: errors, go to definition, rename, docs
-- The servers are system packages, listed in packages/dotfiles-requirements.txt
--
-- Keys that come with Neovim:
--   K    docs for what's under the cursor     grn  rename everywhere
--   grr  list where it's used                 gra  suggested fixes
return {
    'neovim/nvim-lspconfig',
    dependencies = { 'saghen/blink.cmp' },
    config = function()
        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    runtime = { version = 'LuaJIT' },
                    workspace = {
                        checkThirdParty = false,
                        -- so it knows `vim` (Neovim) and `hl` (Hyprland)
                        library = { vim.env.VIMRUNTIME, '/usr/share/hypr/stubs' },
                    },
                },
            },
        })

        -- To add a language: install its server, then add it here
        -- Name in nvim-lspconfig = the command it runs. Skipped if not installed
        local servers = {
            rust_analyzer = 'rust-analyzer',
            lua_ls = 'lua-language-server',
            pyright = 'pyright-langserver',           -- python
            ts_ls = 'typescript-language-server',     -- javascript, typescript, react
            clangd = 'clangd',                        -- c, c++
            jdtls = 'jdtls',                          -- java
            bashls = 'bash-language-server',          -- bash (uses shellcheck for warnings)
            html = 'vscode-html-language-server',
            cssls = 'vscode-css-language-server',
            jsonls = 'vscode-json-language-server',
            tombi = 'tombi',                          -- toml
        }
        for name, command in pairs(servers) do
            if vim.fn.executable(command) == 1 then
                vim.lsp.enable(name)
            end
        end

        -- Show the message at the end of the line, not only the icon
        vim.diagnostic.config({ virtual_text = true })

        vim.api.nvim_create_autocmd('LspAttach', {
            callback = function(args)
                vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf, desc = 'Go to definition' })
            end,
        })
    end,
}
