-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 250 })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("auto_mkdir", { clear = true }),
  callback = function(args)
    local dir = vim.fn.fnamemodify(vim.fn.bufname(args.buf), ":p:h")
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("close_with_q", { clear = true }),
  pattern = { "qf", "help", "lspinfo", "man", "notify", "plans", "popup" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("wrap_spell", { clear = true }),
  pattern = { "gitcommit", "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("cursor_line_priority", { clear = true }),
  callback = function()
    vim.opt.cursorline = true
  end,
})

vim.api.nvim_create_autocmd("WinEnter", {
  group = vim.api.nvim_create_augroup("cursor_line_priority", { clear = true }),
  callback = function()
    vim.opt.cursorline = true
  end,
})

vim.api.nvim_create_autocmd("WinLeave", {
  group = vim.api.nvim_create_augroup("cursor_line_priority", { clear = true }),
  callback = function()
    vim.opt.cursorline = false
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("terminal_config", { clear = true }),
  pattern = "terminal",
  callback = function(args)
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.keymap.set("t", "q", "<c-\\><c-n>", { buffer = args.buf, silent = true })
  end,
})

vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("terminal_config", { clear = true }),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("gruvbox_fixes", { clear = true }),
  pattern = "gruvbox",
  callback = function()
    vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "Pmenu", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#282828" })
    vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#282828" })
    vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#3c3836" })
    vim.api.nvim_set_hl(0, "Trail", { bg = "#fb4934" })
    vim.api.nvim_set_hl(0, "NoicePopup", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoicePopupBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoicePopupBorderCmdline", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderSearch", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderEcho", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderError", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderHint", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderInfo", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderSuccess", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderWarn", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceConfirm", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceConfirmBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceHover", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceHoverBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceHoverCandidate", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceHoverCandidateBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceSignatureActive", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceSignatureActiveBorder", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceSignatureParameter", { bg = "#1d2021" })
    vim.api.nvim_set_hl(0, "NoiceSignatureParameterBorder", { bg = "#1d2021" })
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("last_cursor_position", { clear = true }),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local lcount = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
  group = vim.api.nvim_create_augroup("last_cursor_position_save", { clear = true }),
  callback = function(args)
    local cursor = vim.api.nvim_win_get_cursor(0)
    vim.api.nvim_buf_set_mark(args.buf, '"', cursor[1], cursor[2], {})
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("lsp_document_highlights", { clear = true }),
  callback = function(args)
    -- Only start semantic tokens if there's an active LSP client
    if vim.lsp.get_active_clients({ bufnr = args.buf })[1] then
      pcall(vim.lsp.semantic_tokens.start, args.buf)
    end
  end,
})

vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("resize_splits", { clear = true }),
  callback = function()
    local current_tab = vim.api.nvim_get_current_tabpage()
    vim.api.nvim_tabpage_call_function(current_tab, function()
      vim.cmd("tabdo wincmd =")
    end)
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("diff_config", { clear = true }),
  pattern = "diff",
  callback = function()
    vim.opt_local.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("qf_config", { clear = true }),
  pattern = "qf",
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
  end,
})