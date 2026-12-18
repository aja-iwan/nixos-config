return {
	{
		"folke/tokyonight.nvim",
		priority = 1000,
		lazy = false,
		config = function()
			vim.cmd.colorscheme("tokyonight")
			vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		end,
	},
	{
		"akinsho/bufferline.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = "nvim-tree/nvim-web-devicons",
		keys = {
			{ "_", "<cmd>BufferLineCyclePrev<CR>" },
			{ "+", "<cmd>BufferLineCycleNext<CR>" },
			{ "(", "<cmd>BufferLineMovePrev<CR>" },
			{ ")", "<cmd>BufferLineMoveNext<CR>" },
		},
		opts = {
			options = {
				diagnostics = "nvim_lsp",
				always_show_bufferline = true,
				indicator = {
					icon = "▎",
					style = "underline",
				},
				hover = {
					enabled = true,
					reveal = { "close" },
				},
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = {
				theme = "auto",
				icons_enabled = true,
				globalstatus = true,
			},
		},
	},
	{
		"folke/noice.nvim",
		event = { "BufReadPost", "BufNewFile", "CmdlineEnter" },
		dependencies = "MunifTanjim/nui.nvim",
		opts = {
			cmdline = {
				enabled = true,
				view = "cmdline",
				format = {
					input = { view = "cmdline" },
				},
			},
			presets = {
				bottom_search = true,
				command_palette = false,
				long_message_to_split = true,
			},
		},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			bigfile = { enabled = true },
			quickfile = { enabled = true },
			indent = { enabled = true },
			scope = { enabled = true },
			input = { enabled = true },
			notifier = { enabled = true },
			scroll = { enabled = true },
			words = { enabled = true },
			statuscolumn = { enabled = false },
			dashboard = {
				enabled = true,
				preset = {
          -- stylua: ignore
					keys = {
						{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
						{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
						{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
						{
							icon = " ", key = "c", desc = "Config Nvim",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
						{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
						{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
					},
				},
			},
		},
	},
	{
		"nvim-mini/mini.hipatterns",
		version = false,
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local hipatterns = require("mini.hipatterns")
			hipatterns.setup({
				highlighters = {
					fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
					hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
					todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
					note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
					hex_color = hipatterns.gen_highlighter.hex_color(),
				},
			})
		end,
	},
}
