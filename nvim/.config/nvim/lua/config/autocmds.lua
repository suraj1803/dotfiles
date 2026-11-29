local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight text briefly on yank
autocmd("TextYankPost", {
  group = augroup("core_highlight_yank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- Auto-equalize splits when terminal window is resized
autocmd("VimResized", {
  group = augroup("core_resize_splits", { clear = true }),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- Close utility windows easily with 'q'
autocmd("FileType", {
  group = augroup("core_close_with_q", { clear = true }),
  pattern = {
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "checkhealth",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true, desc = "Close window" })
  end,
})

-- Enable soft word-wrapping only for Markdown files (handles window-local wrap across buffer switches)
autocmd({ "FileType", "BufWinEnter" }, {
  group = augroup("core_markdown_wrap", { clear = true }),
  callback = function(event)
    local is_markdown = vim.bo[event.buf].filetype == "markdown"
    vim.opt_local.wrap = is_markdown
    vim.opt_local.linebreak = is_markdown
    vim.opt_local.breakindent = is_markdown
  end,
})
