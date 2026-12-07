local function augroup(name)
    return vim.api.nvim_create_augroup("thecatster_" .. name, { clear = true })
end
local autocmd = vim.api.nvim_create_autocmd

-- Automatic comment continuation is annoying
autocmd("FileType", {
    group = augroup("formatoptions"),
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- Strip trailing whitespace and trailing blank lines on save, keeping the
-- cursor/view and search history intact.
autocmd("BufWritePre", {
    group = augroup("trim_whitespace"),
    callback = function(ev)
        if not vim.bo[ev.buf].modifiable or vim.bo[ev.buf].binary then
            return
        end
        local view = vim.fn.winsaveview()
        vim.cmd([[keeppatterns silent! %s/\s\+$//e]])
        vim.cmd([[keeppatterns silent! %s/\n\+\%$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Jump to last edit position when reopening a file
autocmd("BufReadPost", {
    group = augroup("last_loc"),
    callback = function(ev)
        local buf = ev.buf
        if vim.b[buf].last_loc_done or vim.api.nvim_buf_get_name(buf):find("/%.git/") then
            return
        end
        vim.b[buf].last_loc_done = true
        local mark = vim.api.nvim_buf_get_mark(buf, '"')
        if mark[1] > 1 and mark[1] <= vim.api.nvim_buf_line_count(buf) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Highlight on yank
autocmd("TextYankPost", {
    group = augroup("highlight_yank"),
    callback = function()
        vim.hl.on_yank({ timeout = 500 })
    end,
})

-- Prefer LSP folding when the attached server supports it
autocmd("LspAttach", {
    group = augroup("lsp_folds"),
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method("textDocument/foldingRange") then
            local win = vim.api.nvim_get_current_win()
            vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end
    end,
})
