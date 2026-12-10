-- Personal keymaps
local map = vim.keymap.set

-- Leader key is Space, configured in init.lua.
local opts = { noremap = true, silent = true }

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit all windows" })
map("n", "<leader>?", "<cmd>WhichKey<CR>", { desc = "Show keymaps" })

-- Search navigation
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up (centered)" })

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Visual indentation
map("v", "<", "<gv", { desc = "Indent selection left" })
map("v", ">", ">gv", { desc = "Indent selection right" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

-- Space + h: Focus file explorer
map("n", "<leader>h", function()
    require("nvim-tree.api").tree.focus()
end, { desc = "Focus file explorer" })

-- Space + l: Focus code editor to the right
map("n", "<leader>l", function()
    vim.cmd("wincmd l")
end, { desc = "Focus code editor" })

-- Space + e: Toggle file explorer
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>",
    { desc = "Toggle file explorer" })

-- Space + t: Toggle floating terminal
map("n", "<leader>t", "<cmd>ToggleTerm direction=float<CR>",
    { desc = "Toggle floating terminal" })

-- LSP and diagnostics
map("n", "gd", vim.lsp.buf.definition,
    { desc = "Go to definition" })

map("n", "K", vim.lsp.buf.hover,
    { desc = "Show symbol information" })

map("n", "<leader>d", vim.diagnostic.open_float,
    { desc = "Show diagnostic details" })

map("n", "<leader>rn", vim.lsp.buf.rename,
    { desc = "Rename symbol" })

map("n", "]d", vim.diagnostic.goto_next,
    { desc = "Next diagnostic" })

map("n", "[d", vim.diagnostic.goto_prev,
    { desc = "Previous diagnostic" })

-- Reload init.lua
map("n", "<leader>r", "<cmd>source $MYVIMRC<CR>",
    { desc = "Reload init.lua" })
