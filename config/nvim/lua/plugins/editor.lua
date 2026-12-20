return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<MiddleMouse>", mode = { "n", "i", "v", "o" }, hidden = true },
				{ "<Left>", mode = { "n", "i", "v" }, hidden = true },
				{ "<Right>", mode = { "n", "i", "v" }, hidden = true },
				{ "<Up>", mode = { "n", "i", "v" }, hidden = true },
				{ "<Down>", mode = { "n", "i", "v" }, hidden = true },
				{ "<C-z>", mode = { "n", "i", "v" }, hidden = true },
				{ "<C-s>", mode = { "i", "v" }, hidden = true },
				{ "q", mode = { "n", "v" }, hidden = true },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer local keymaps",
			},
		},
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "-" },
				topdelete = { text = "^" },
				changedelete = { text = "*" },
				untracked = { text = "?" },
			},
			signs_staged = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "-" },
				topdelete = { text = "^" },
				changedelete = { text = "*" },
				untracked = { text = "!" },
			},
		},
	},
	{
		"nvim-telescope/telescope.nvim",
		version = false,
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			require("telescope").setup({
				defaults = {
					file_ignore_patterns = {
						"Android/.*",
						"build/.*",
						"temp%-repo/.*",
					},
					layout_strategy = "horizontal",
					layout_config = {
						horizontal = {
							preview_width = 0.5,
						},
						vertical = {
							mirror = false,
						},
						width = 0.8,
						height = 0.9,
					},
				},
			})
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "Telescope find files" })
			vim.keymap.set("n", "<leader>g", builtin.live_grep, { desc = "Telescope live grep" })
			vim.keymap.set("n", "<leader>r", builtin.oldfiles, { desc = "Telescope oldfiles" })
			vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "Telescope buffers" })
			vim.keymap.set("n", "<leader>h", builtin.help_tags, { desc = "Telescope help tags" })
		end,
	},
	{
		"stevearc/oil.nvim",
		lazy = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{
				"<leader><leader>",
				function()
					local oil = require("oil")
					if vim.bo.filetype == "oil" then
						oil.close()
					else
						oil.open()
					end
				end,
				desc = "Toggle file explorer",
			},
		},
		opts = {
			default_file_explorer = true,
			columns = { "icon" },
			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,
			view_options = { show_hidden = true },
			keymaps = {
				["<C-h>"] = false,
				["<C-l>"] = false,
				["l"] = { "actions.select", mode = "n" },
				["h"] = { "actions.parent", mode = "n" },
			},
		},
	},
	{
		"jiaoshijie/undotree",
		cmd = "Undotree",
		keys = {
			{
				"<C-u>",
				function()
					require("undotree").toggle()
				end,
				desc = "Toggle undotree",
			},
		},
		opts = {
			float_diff = true,
			layout = "left_bottom",
			position = "left",
		},
	},
}
