local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"

-- Indentation
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.scrolloff = 8
opt.isfname:append("@-@")

-- Files / undo
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undodir"

-- Search
opt.hlsearch = false
opt.incsearch = true

-- UI
opt.termguicolors = true
opt.winborder = "rounded" -- borders for LSP hovers, signature help, etc.
opt.splitright = true
opt.splitbelow = true
opt.showmode = false -- lualine shows the mode

-- Faster CursorHold / which-key popup
opt.updatetime = 250
opt.timeoutlen = 400

-- System clipboard. Deferred: on WSL the clipboard provider probe is slow
-- and would otherwise add tens of ms to startup.
vim.schedule(function()
    opt.clipboard = "unnamedplus"
end)

-- Folding: treesitter by default, switched to LSP folds when a server supports
-- them (see autocmds.lua). Everything starts unfolded.
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldcolumn = "1"
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Command-line completion
opt.wildmode = { "longest", "list" }
opt.wildignore:append({
    ".hg", ".git", ".svn", "*.orig",
    "*.aux", "*.out", "*.toc",
    "*.bmp", "*.gif", "*.jpg", "*.jpeg", "*.png",
    "*.sw?", "*.DS_Store", "*/tmp/**", "*.o", "*.hi",
})

-- Use ripgrep for :grep
if vim.fn.executable("rg") == 1 then
    opt.grepprg = "rg --vimgrep --smart-case"
    opt.grepformat = "%f:%l:%c:%m"
end

-- Diagnostics
vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
    float = { source = "if_many" },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.INFO] = " ",
            [vim.diagnostic.severity.HINT] = "󰌵 ",
        },
    },
})
