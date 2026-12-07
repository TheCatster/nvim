-- nvim-treesitter `main` branch: it only installs parsers/queries. Highlighting,
-- folding and indentation are Neovim built-ins enabled per filetype below.
-- Installing parsers needs the `tree-sitter` CLI (e.g. `cargo install tree-sitter-cli`).
local parsers = {
    "lua",
    "rust",
    "c",
    "python",
    "julia",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "bash",
    "cpp",
    "javascript",
    "typescript",
    "tsx",
    "json",
    "yaml",
    "toml",
    "regex",
    "go",
    "dockerfile",
    "zig",
    -- "latex" intentionally left out: vimtex handles LaTeX
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- does not support lazy-loading
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")

        local installed = ts.get_installed()
        local missing = vim.tbl_filter(function(p)
            return not vim.list_contains(installed, p)
        end, parsers)
        if #missing > 0 then
            if vim.fn.executable("tree-sitter") == 1 then
                ts.install(missing) -- async, does not block startup
            else
                vim.notify(
                    "tree-sitter CLI not found; cannot install parsers: " .. table.concat(missing, ", "),
                    vim.log.levels.WARN
                )
            end
        end

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("thecatster_treesitter", { clear = true }),
            callback = function(ev)
                if not pcall(vim.treesitter.start, ev.buf) then
                    return
                end
                vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                if ev.match == "markdown" then
                    vim.bo[ev.buf].syntax = "on" -- keep regex highlighting as before
                end
            end,
        })
    end,
}
