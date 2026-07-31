vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]])
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex, { noremap = true, silent = true, desc = "Open file explorer" })

local function resize_vertical_height(amount)
    local win = vim.api.nvim_get_current_win()       -- get current window
    local current_height = vim.api.nvim_win_get_height(win) -- get current height
    vim.api.nvim_win_set_height(win, current_height + amount) -- set new height
end
vim.keymap.set('n', '<leader>+', function() resize_vertical_height(3) end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>-', function() resize_vertical_height(-3) end, { noremap = true, silent = true })

vim.keymap.set('n', '<Esc>', ':noh<CR><Esc>')

vim.keymap.set('n', 'gd', vim.lsp.buf.definition)       -- Go to definition
vim.keymap.set('n', 'gr', vim.lsp.buf.references)       -- Find references
vim.keymap.set('n', 'K', vim.lsp.buf.hover)             -- Show documentation
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename)   -- Rename symbol
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action) -- Code actions
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation)   -- Go to implementation
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end)                                                    -- Format file

vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)  -- Previous diagnostic
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)  -- Next diagnostic
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float) -- Show error
