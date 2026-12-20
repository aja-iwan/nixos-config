-- Wim keymaps --

local set = vim.keymap.set

-- Helpers --

local function disable(keys, modes)
	for _, key in ipairs(keys) do
		set(modes, key, "<Nop>", { silent = true, desc = "Disable " .. key })
	end
end

-- Escape --

set({ "i", "n", "s" }, "<esc>", function()
	vim.cmd.nohlsearch()
	local ls = package.loaded.luasnip
	if ls and ls.expand_or_jumpable() then
		ls.unlink_current()
	end
	return "<esc>"
end, { expr = true, desc = "Escape and nohlsearch" })

-- Cursor movement --

set({ "n", "x", "o" }, "W", "b", { desc = "Previous word start" })
set({ "n", "x", "o" }, "E", "ge", { desc = "Previous word end" })

set({ "n", "x", "o" }, "gg", "%", { desc = "Goto match" })
set({ "n", "x", "o" }, "H", "^", { desc = "Goto bol" })
set({ "n", "x", "o" }, "J", "G", { desc = "Goto eof" })
set({ "n", "x", "o" }, "K", "gg", { desc = "Goto bof" })
set({ "n", "x", "o" }, "L", "$", { desc = "Goto eol" })

set("i", "<C-h>", "<Left>", { desc = "Move cursor left" })
set("i", "<C-j>", "<Down>", { desc = "Move cursor down" })
set("i", "<C-k>", "<Up>", { desc = "Move cursor up" })
set("i", "<C-l>", "<Right>", { desc = "Move cursor right" })

set({ "n", "x", "i" }, "<C-b>", "<C-p>", { desc = "Previous line or completion" })

-- Operator-pending --

set("o", "w", "iw", { desc = "Inner word" })

-- Scrolling --

set({ "n", "x" }, "t", "<C-u>", { desc = "Scroll half page up" })
set({ "n", "x" }, "T", "<C-b>", { desc = "Scroll page up" })
set({ "n", "x" }, "b", "<C-d>", { desc = "Scroll half page down" })
set({ "n", "x" }, "B", "<C-f>", { desc = "Scroll page down" })

-- Repeat --

set({ "n", "x" }, ".", ";", { desc = "Repeat last f/t" })
set({ "n", "x" }, "*", ".", { desc = "Repeat last change" })

-- Search and replace --

set({ "n", "x" }, "n", "nzzzv", { desc = "Next match (centered)" })
set({ "n", "x" }, "N", "Nzzzv", { desc = "Previous match (centered)" })
set({ "n", "x" }, "s", "*", { desc = "Search word forward" })
set({ "n", "x" }, "S", "#", { desc = "Search word backward" })

set("n", "<C-s>", ":%s//gc<Left><Left><Left>", { desc = "Substitute" })
set("n", "<C-d>", ":%s///gc<Left><Left><Left><Left>", { desc = "Delete matches" })

-- Line editing --

set("n", "m", "o<Esc>", { desc = "Insert line below" })
set("n", "M", "O<Esc>", { desc = "Insert line above" })
set("n", "<C-m>", "i<Space><Esc>", { desc = "Insert space" })
set({ "n", "x", "i" }, "<C-x>", "<BS>", { desc = "Backspace" })

set({ "n", "x" }, "_", "J", { desc = "Join lines" })
set({ "n", "x" }, "+", "<C-a>", { desc = "Increment number" })
set({ "n", "x" }, "-", "<C-x>", { desc = "Decrement number" })

-- Indentation and moving lines --

set("n", "<C-h>", "<<", { desc = "Unindent line" })
set("n", "<C-l>", ">>", { desc = "Indent line" })
set("n", "<C-j>", ":m .+1<CR>==", { silent = true, desc = "Move line down" })
set("n", "<C-k>", ":m .-2<CR>==", { silent = true, desc = "Move line up" })

set("x", "<C-h>", "<gv", { desc = "Unindent selection" })
set("x", "<C-l>", ">gv", { desc = "Indent selection" })
set("x", "<C-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
set("x", "<C-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Registers, deletion, and paste --

set({ "n", "x" }, "d", '"_d', { desc = "Delete without yank" })
set({ "n", "x" }, "D", '"_D', { desc = "Delete to eol without yank" })
set("n", "x", '"_x', { desc = "Delete char without yank" })
set("n", "X", '"_X', { desc = "Delete char before without yank" })
set("x", "<C-p>", '"_dP', { desc = "Paste without yanking selection" })

-- Undo and history --

set("n", "U", "<C-r>", { desc = "Redo" })
set("n", "<C-u>", function()
	require("undotree").toggle()
end, { silent = true, desc = "Toggle undotree" })

-- Windows and buffers --

set({ "n", "x" }, "<Left>", "<C-w>h", { desc = "Go to left window" })
set({ "n", "x" }, "<Down>", "<C-w>j", { desc = "Go to lower window" })
set({ "n", "x" }, "<Up>", "<C-w>k", { desc = "Go to upper window" })
set({ "n", "x" }, "<Right>", "<C-w>l", { desc = "Go to right window" })

set("n", "Q", "<cmd>bdelete<CR>", { silent = true, desc = "Close buffer" })
set("n", "<C-q>", "<cmd>bdelete<CR>", { silent = true, desc = "Close buffer" })

-- Modes, commands, and utilities --

set({ "n", "x" }, "q", "<C-v>", { desc = "Visual block mode" })
set({ "n", "x" }, ";", ":", { desc = "Command line" })
set({ "n", "x" }, "<C-r>", "<C-l>", { desc = "Redraw screen" })

-- LSP --

set("n", "G", function()
	vim.lsp.buf.hover()
end, { desc = "LSP hover" })

-- Disabled keys --

disable({ "<MiddleMouse>" }, { "n", "v", "i", "o" })
disable({ "<C-z>" }, { "n", "x", "i" })
disable({ "<C-p>" }, { "n", "i" })
disable({ "<C-a>", "<C-f>" }, { "n", "x" })
disable({ "`", "@", "#", "$", "%", "^" }, { "n", "x" })
disable({ "<Left>", "<Down>", "<Up>", "<Right>" }, "i")
