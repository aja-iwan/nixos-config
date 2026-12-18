return {
	{
		"nvim-treesitter/nvim-treesitter",
		version = false,
		event = { "BufReadPost", "BufNewFile" },
		build = ":TSUpdate",
    -- stylua: ignore start
    config = function()
      require("nvim-treesitter").install({
        "bash", "c", "diff", "html", "javascript", "jsdoc", "json", "lua", "luadoc", "luap",
        "markdown", "markdown_inline", "printf", "python", "query", "regex", "toml", "tsx",
        "typescript", "vim", "vimdoc", "xml", "yaml",
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "sh", "bash", "c", "diff", "html", "javascript", "json", "lua", "markdown",
          "python", "query", "toml", "typescript", "typescriptreact", "vim", "help", "xml", "yaml",
        },
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
		-- stylua: ignore end
	},
	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			opts = {
				enable_close = true,
				enable_rename = true,
				enable_close_on_slash = false,
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			enable = true,
			multiwindow = true,
			max_lines = 1,
			min_window_height = 20,
			multiline_threshold = 1,
		},
	},
}
