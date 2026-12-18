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
		"nvim-mini/mini.files",
		version = false,
		keys = {
			{
				"<leader><leader>",
				function()
					local files = require("mini.files")
					if files.close() then
						return
					end

					-- Dua kolom: direktori dan preview
					local w = files.config.windows
					local total = vim.o.columns
					w.width_focus = math.floor(total * 0.5) - 2
					w.width_preview = total - (w.width_focus + 2) - 2

					local name = vim.api.nvim_buf_get_name(0)
					files.open(vim.uv.fs_stat(name) and name or nil, false)
				end,
				desc = "Toggle file explorer",
			},
		},
		opts = {
			windows = {
				max_number = 2,
				preview = true,
			},
			options = {
				permanent_delete = true,
				use_as_default_explorer = true,
			},
		},
		config = function(_, opts)
			require("mini.files").setup(opts)

			-- Tinggi: antara tabline dan statusline
			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup("mini_files_fullscreen", { clear = true }),
				pattern = "MiniFilesWindowUpdate",
				callback = function(args)
					local win = args.data.win_id
					local config = vim.api.nvim_win_get_config(win)
					local top = vim.o.showtabline > 0 and 1 or 0
					local bottom = vim.o.cmdheight + (vim.o.laststatus > 0 and 1 or 0)
					config.row = top
					config.height = vim.o.lines - top - bottom - 2
					vim.api.nvim_win_set_config(win, config)
				end,
			})
		end,
	},
}
