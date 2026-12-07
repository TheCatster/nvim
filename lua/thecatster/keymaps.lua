-- Global keymaps. Plugin keymaps live in their plugin spec (`keys = {...}`) so
-- the plugin is only loaded when the key is first pressed. LSP keymaps are set
-- per buffer in lua/plugins/lsp.lua.
local map = vim.keymap.set

-- Save faster
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save Buffer" })

-- Diagnostics (work without an LSP too, e.g. from linters)
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "gl", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
-- NOTE: kept as in the old config: `c[` goes to the next diagnostic, `c]` to the previous.
map("n", "<leader>c[", function()
    vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next Diagnostic" })
map("n", "<leader>c]", function()
    vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous Diagnostic" })
