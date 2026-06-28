require('settings')
require('keymaps')
require('lsp')

require('codecompanion').setup({
	interactions = {
		chat = {
			adapter = 'ollama',
			model = 'qwen3-coder:30B'
		}
	},
	display = {
		chat = {
			window = {
				position = 'right',
				width = 0.33
			}
		}
	},
	adapters = {
		http = {
			ollama = function()
				return require("codecompanion.adapters").extend("ollama", {
					parameters = {
						keep_alive = '30m'
					}
				})
			end
		}
	}
})
