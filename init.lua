-- Requires Neovim 0.12+ (native vim.lsp.config, nvim-treesitter `main`, etc.)
if vim.fn.has("nvim-0.12") == 0 then
    local v = vim.version()
    vim.api.nvim_echo({
        { ("This config requires Neovim >= 0.12 (found %d.%d.%d).\n"):format(v.major, v.minor, v.patch), "ErrorMsg" },
        { "Upgrade Neovim, or start with `nvim --clean`.", "WarningMsg" },
    }, true, {})
    return
end

-- Byte-compile and cache Lua modules for faster startup.
vim.loader.enable()

-- Leader must be set before lazy.nvim loads so plugin mappings use it.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("thecatster")
