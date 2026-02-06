vim.lsp.config.python = {
	cmd = { 'pyright-langserver', '--stdio'},
	root_markers = { '.git', 'requirements.txt' },
	filetypes = { 'python' },
}

vim.lsp.config.yaml = {
	cmd = { "yaml-language-server", "--stdio" },
	root_markers = { '.git' },
	filetypes = { 'yaml', 'yml', 'salt' },
}

vim.lsp.config.c = {
	cmd = { 'clangd' },
	root_markers = { '.git', '.clangd', 'compile_commands.json' },
	filetypes = { 'c', 'cpp' },
}

vim.lsp.enable({'python', 'yaml', 'c'})

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)

		-- Activate completion if available
		if client:supports_method('textDocument/completion') then
			local trigger_chars = (function(t) for i=32,126 do t[#t+1]=string.char(i) end return t end)({})
			client.server_capabilities.completionProvider.triggerCharacters = trigger_chars
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end

		-- Completion keymap
		vim.keymap.set('i', '<Tab>', function()
			return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
		end, { expr = true })

		vim.keymap.set('i', '<S-Tab>', function()
 			return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
		end, { expr = true })

		-- Formatting keymap
        if client:supports_method('textDocument/formatting') then
            vim.keymap.set('n', '<leader>f', function()
                vim.lsp.buf.format({
                    filter = function(c)
                        return c.id == client.id
                    end,
                    bufnr = ev.buf,
                })
            end, { buffer = ev.buf, desc = "Format document with LSP" })
        end
	end,
})

vim.cmd('set completeopt+=noselect')
vim.diagnostic.config({
	-- virtual_lines = { current_line = true }
	virtual_text = true
})

