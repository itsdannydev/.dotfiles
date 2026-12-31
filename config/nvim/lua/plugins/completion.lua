-- Autocomplete while typing
return {
    'saghen/blink.cmp',
    version = '1.*', -- v2 is still changing a lot
    opts = {
        -- Enter accepts, but only after picking something with Tab or the arrows
        keymap = {
            preset = 'enter',
            ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
            ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
        },
        completion = {
            list = { selection = { preselect = false } },
            documentation = { auto_show = true },
        },
    },
}
