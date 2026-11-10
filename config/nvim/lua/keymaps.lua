local map = function(mode, lhs, rhs, opts)
	opts = opts or {}
	if type(opts) == "string" then
		opts = { desc = opts }
	end
	opts.silent = opts.silent ~= false
	vim.keymap.set(mode, lhs, rhs, opts)
end

-- Clear search highlight
map("n", "<esc><esc>", vim.cmd.nohlsearch, "Clear search highlight")

-- File Explorers
map("n", "-", "<CMD>Oil<CR>", "Open parent directory (Oil)")

-- Window Navigation
map("n", "<C-h>", "<C-w>h", "Window left")
map("n", "<C-j>", "<C-w>j", "Window down")
map("n", "<C-k>", "<C-w>k", "Window up")
map("n", "<C-l>", "<C-w>l", "Window right")

-- Window Splitting & Management
map("n", "<leader>sv", "<CMD>vsplit<CR>", "Split window vertically")
map("n", "<leader>sh", "<CMD>split<CR>", "Split window horizontally")
map("n", "<leader>se", "<C-w>=", "Make splits equal size")
map("n", "<leader>sx", "<CMD>close<CR>", "Close current split")

-- Buffer Navigation & Management
map("n", "<S-h>", "<CMD>bprevious<CR>", "Previous buffer")
map("n", "<S-l>", "<CMD>bnext<CR>", "Next buffer")
map("n", "<leader>bd", "<CMD>bdelete<CR>", "Delete buffer")
map("n", "<leader>bk", "<CMD>bdelete!<CR>", "Kill buffer (force)")

-- Better Visual Indentation (keeps selection)
-- These use "x" rather than "v" so they don't fire in Select mode, where typing
-- must replace the snippet placeholder.
map("x", "<", "<gv", "Indent left")
map("x", ">", ">gv", "Indent right")

-- Move visual lines up / down
map("x", "J", ":m '>+1<CR>gv=gv", "Move selection down")
map("x", "K", ":m '<-2<CR>gv=gv", "Move selection up")

-- Clipboard & Blackhole Delete Helper
map({ "n", "x" }, "<leader>d", '"_d', "Blackhole delete")
map("x", "<leader>p", '"_dP', "Paste without replacing register")
map("n", "x", '"_x', "Delete character without register")

-- Terminal
local term_buf
map("n", "<leader>tt", function()
	local win = term_buf and vim.fn.bufwinid(term_buf) or -1
	if win ~= -1 then
		pcall(vim.api.nvim_win_close, win, false)
		return
	end
	vim.cmd("botright 12split")
	if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
		vim.api.nvim_set_current_buf(term_buf)
	else
		vim.cmd.terminal()
		term_buf = vim.api.nvim_get_current_buf()
	end
	vim.cmd.startinsert()
end, "Toggle terminal")
map("t", "<Esc><Esc>", [[<C-\><C-n>]], "Exit terminal insert mode")

-- Diagnostics & Trouble
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics float")
map("n", "<leader>q", function()
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			vim.cmd("cclose")
			return
		end
	end
	if #vim.fn.getqflist() == 0 then
		vim.diagnostic.setqflist()
	end
	if #vim.fn.getqflist() == 0 then
		vim.notify("Quickfix list is empty", vim.log.levels.INFO)
		return
	end
	vim.cmd("copen")
end, "Toggle quickfix list")

map("n", "<leader>xx", "<CMD>Trouble diagnostics toggle<CR>", "Trouble diagnostics")
map("n", "<leader>xd", "<CMD>Trouble diagnostics toggle filter.buf=0<CR>", "Trouble buffer diagnostics")
map("n", "<leader>xt", "<CMD>TodoTrouble<CR>", "Trouble TODOs")

-- Quickfix Navigation
map("n", "]q", "<CMD>cnext<CR>", "Next quickfix item")
map("n", "[q", "<CMD>cprev<CR>", "Prev quickfix item")

-- Trouble Navigation (only when a Trouble window is open)
map("n", "]t", function()
	require("trouble").next({ skip_groups = true, jump = true })
end, "Next Trouble item")
map("n", "[t", function()
	require("trouble").prev({ skip_groups = true, jump = true })
end, "Prev Trouble item")

-- Harpoon (Harpoon2)
map("n", "<leader>ha", function() require("harpoon"):list():add() end, "Harpoon add file")
map("n", "<leader>hh", function()
	local harpoon = require("harpoon")
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, "Harpoon quick menu")
map("n", "<leader>1", function() require("harpoon"):list():select(1) end, "Harpoon slot 1")
map("n", "<leader>2", function() require("harpoon"):list():select(2) end, "Harpoon slot 2")
map("n", "<leader>3", function() require("harpoon"):list():select(3) end, "Harpoon slot 3")
map("n", "<leader>4", function() require("harpoon"):list():select(4) end, "Harpoon slot 4")

-- Telescope
-- Required inside the mappings so that Telescope stays lazy-loaded.
local function dropdown(opts)
	opts = opts or {}
	return require("telescope.themes").get_dropdown(vim.tbl_extend("force", {
		winblend = 10,
		previewer = false,
		layout_strategy = "horizontal",
		layout_config = {
			width = 0.9,
			height = 0.8,
			preview_cutoff = 120,
			prompt_position = "top",
			preview_width = 0.5,
		},
	}, opts))
end

local function helix_picker(opts)
	opts = opts or {}
	return require("telescope.themes").get_dropdown(vim.tbl_extend("force", {
		winblend = 10,
		previewer = true,
		layout_strategy = "horizontal",
		layout_config = {
			width = 0.95,
			height = 0.85,
			prompt_position = "top",
			preview_width = 0.55,
		},
	}, opts))
end

map("n", "<leader>ff", function() require("telescope.builtin").find_files(helix_picker({ prompt_title = "Find Files" })) end, "Find files (preview)")
map("n", "<leader><space>", function() require("telescope.builtin").find_files(helix_picker({ prompt_title = "Find Files" })) end, "Find files (preview)")
map("n", "<leader>fg", function() require("telescope.builtin").live_grep(dropdown({ prompt_title = "Live Grep", previewer = true })) end, "Live grep")
map("n", "<leader>fw", function()
	require("telescope.builtin").grep_string(dropdown({
		prompt_title = "Search Word",
		word_match = "-w",
		default_text = vim.fn.expand("<cword>"),
		search = vim.fn.expand("<cword>"),
		previewer = true,
	}))
end, "Search word under cursor")
map("n", "<leader>fb", function() require("telescope.builtin").buffers(dropdown({ prompt_title = "Buffers" })) end, "Buffers list")
map("n", "<leader>fh", function() require("telescope.builtin").help_tags(dropdown({ prompt_title = "Help Tags" })) end, "Help tags")
map("n", "<leader>fr", function() require("telescope.builtin").oldfiles(dropdown({ prompt_title = "Recent Files" })) end, "Recent files")
map("n", "<leader>ft", "<CMD>TodoTelescope<CR>", "Find TODOs")
map("n", "<leader>/", function() require("telescope.builtin").current_buffer_fuzzy_find(dropdown({ prompt_title = "Fuzzy Search Buffer" })) end, "Search buffer")

-- Dotnet build & Utilities
map("n", "<leader>b", function() require("configs.dotnet").dotnet_build() end, "Dotnet build")
map("n", "<leader>ym", function()
	vim.fn.setreg("+", vim.fn.execute("messages"))
	print("Messages copied to clipboard")
end, "Copy :messages to clipboard")
