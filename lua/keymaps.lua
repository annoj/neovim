vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]])
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex, { noremap = true, silent = true, desc = "Open file explorer" })

local function resize_vertical_height(amount)
    local win = vim.api.nvim_get_current_win()       -- get current window
    local current_height = vim.api.nvim_win_get_height(win) -- get current height
    vim.api.nvim_win_set_height(win, current_height + amount) -- set new height
end
vim.keymap.set('n', '<leader>+', function() resize_vertical_height(3) end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>-', function() resize_vertical_height(-3) end, { noremap = true, silent = true })
