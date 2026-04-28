-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

map("n", "<leader>,", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer" })
map("n", "<leader>.", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<leader><leader>", "<c-^>", { desc = "Last buffer" })

map("n", "<leader>+", "<cmd>vertical resize +5<cr>", { desc = "Increase width" })
map("n", "<leader>-", "<cmd>vertical resize -5<cr>", { desc = "Decrease width" })
map("n", "<leader>_", "<cmd>horizontal resize +5<cr>", { desc = "Increase height" })
map("n", "<leader>=", "<cmd>horizontal resize -5<cr>", { desc = "Decrease height" })

map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map("n", "<leader>Y", '"+yG', { desc = "Yank all to clipboard" })

map("n", "<leader>u", "<cmd>UndotreeToggle<cr>", { desc = "Toggle undo tree" })

map("n", "<leader>w", "<cmd>w<cr><cmd>echo<cr>", { desc = "Save and notify" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Close buffer" })

map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Move down (wrapped)" })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Move up (wrapped)" })

map("n", "n", "nzzzv", { desc = "Search next centered" })
map("n", "N", "Nzzzv", { desc = "Search previous centered" })
map("n", "<c-o>", "<c-o>zz", { desc = "Jump back centered" })
map("n", "<c-i>", "<c-i>zz", { desc = "Jump forward centered" })

map("n", "<tab>", function()
  if #vim.tbl_filter(function(win)
    return vim.api.nvim_win_get_config(win).relative ~= ""
  end, vim.api.nvim_list_wins()) > 0 then
    vim.cmd("wincmd p")
  else
    vim.cmd("BufferLineCycleNext")
  end
end, { desc = "Alternate buffer or window" })

map("n", "<s-tab>", function()
  vim.cmd("wincmd p")
end, { desc = "Previous window" })

map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

map("t", "<Esc>", "<c-\\><c-n>", { desc = "Exit terminal mode" })
map("t", "<C-w>", "<c-\\><c-w>", { desc = "Window command in terminal" })
map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Window left in terminal" })
map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Window down in terminal" })
map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Window up in terminal" })
map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Window right in terminal" })

map("n", "<leader>gg", "<cmd>Lazygit<cr>", { desc = "Open Lazygit" })
map("n", "<leader>gs", "<cmd>Git<cr>", { desc = "Open Git" })
map("n", "<leader>gf", "<cmd>GF<cr>", { desc = "Go to file under cursor" })
map("n", "<leader>gh", "<cmd>GBrowse<cr>", { desc = "Open GitHub/Bitbucket" })

map("n", "<leader>te", "<cmd>Terminal<cr>", { desc = "Open terminal" })

map("n", "<leader>bb", "<cmd>BufferLinePick<cr>", { desc = "Pick buffer" })
map("n", "<leader>bd", "<cmd>BufferLinePickClose<cr>", { desc = "Delete buffer" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", { desc = "Close other buffers" })

map("n", "<leader>1", "<cmd>BufferLineGoToBuffer 1<cr>", { desc = "Go to buffer 1" })
map("n", "<leader>2", "<cmd>BufferLineGoToBuffer 2<cr>", { desc = "Go to buffer 2" })
map("n", "<leader>3", "<cmd>BufferLineGoToBuffer 3<cr>", { desc = "Go to buffer 3" })
map("n", "<leader>4", "<cmd>BufferLineGoToBuffer 4<cr>", { desc = "Go to buffer 4" })
map("n", "<leader>5", "<cmd>BufferLineGoToBuffer 5<cr>", { desc = "Go to buffer 5" })
map("n", "<leader>6", "<cmd>BufferLineGoToBuffer 6<cr>", { desc = "Go to buffer 6" })
map("n", "<leader>7", "<cmd>BufferLineGoToBuffer 7<cr>", { desc = "Go to buffer 7" })
map("n", "<leader>8", "<cmd>BufferLineGoToBuffer 8<cr>", { desc = "Go to buffer 8" })
map("n", "<leader>9", "<cmd>BufferLineGoToBuffer 9<cr>", { desc = "Go to buffer 9" })

map("n", "<leader>ls", "<cmd>LspStart<cr>", { desc = "Start LSP" })
map("n", "<leader>lr", "<cmd>LspRestart<cr>", { desc = "Restart LSP" })

vim.keymap.set("n", "zR", function()
  require("ufo").openAllFolds()
end, { desc = "Open all folds" })

vim.keymap.set("n", "zM", function()
  require("ufo").closeAllFolds()
end, { desc = "Close all folds" })

map("n", "]d", function()
  vim.diagnostic.goto({ severity = vim.diagnostic.severity.ERROR, float = false })
end, { desc = "Next diagnostic error" })
map("n", "[d", function()
  vim.diagnostic.goto({ severity = vim.diagnostic.severity.ERROR, float = false, prev = true })
end, { desc = "Previous diagnostic error" })