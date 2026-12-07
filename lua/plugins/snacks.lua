-- snacks.nvim: fuzzy finder (replaces Telescope + extensions), file explorer,
-- big-file guard, fast first render, nicer vim.ui.input / notifications.
local function pick(source, opts)
    return function()
        Snacks.picker[source](opts)
    end
end

return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@module "snacks"
    ---@type snacks.Config
    opts = {
        bigfile = { enabled = true },
        quickfile = { enabled = true },
        input = { enabled = true },
        notifier = { enabled = true },
        words = { enabled = true }, -- highlight LSP references under cursor
        explorer = { replace_netrw = false }, -- keep netrw (+ netrw.nvim icons)
        picker = {
            enabled = true,
            ui_select = true, -- vim.ui.select (code actions, etc.) uses the picker
            sources = {
                files = { exclude = { ".git", "node_modules", ".idea" } },
                grep = { exclude = { ".git", "node_modules", ".idea" } },
            },
        },
    },
    keys = {
        -- Same keys as the old Telescope setup
        { "<leader>ff", pick("files"), desc = "Find Files" },
        { "<leader>fs", pick("grep"), desc = "Find String" },
        { "<leader>fb", pick("buffers"), desc = "Find Buffers" },
        { "<leader>fc", pick("yanky"), desc = "Find Clipboard", mode = { "n", "x" } },
        { "<leader>fh", pick("help"), desc = "Find Help" },
        { "<leader>fk", pick("keymaps"), desc = "Find Keymaps" },
        { "<leader>fd", pick("commands", { pattern = "Dap" }), desc = "Debugger Commands" },
        { "<leader>fq", pick("smart"), desc = "Find Files by Frecency" },
        {
            "<leader>fm",
            pick("files", { ft = { "png", "jpg", "jpeg", "gif", "bmp", "webp", "svg", "pdf", "mp4", "webm" } }),
            desc = "Find Media Files",
        },
        { "<leader>fe", function() Snacks.explorer() end, desc = "File Explorer" },
        -- New
        { "<leader>fr", pick("resume"), desc = "Resume Last Search" },
        { "<leader>fo", pick("recent"), desc = "Find Recent Files" },
        { "<leader>fw", pick("grep_word"), desc = "Find Word Under Cursor", mode = { "n", "x" } },
        { "<leader>f/", pick("lines"), desc = "Find in Buffer" },
        { "<leader>fg", pick("git_status"), desc = "Find Git Changes" },
        { "<leader>fx", pick("diagnostics"), desc = "Find Diagnostics" },
        { "<leader>fp", pick("projects"), desc = "Find Projects" },
        { "<leader>fn", function() Snacks.notifier.show_history() end, desc = "Notification History" },
        { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference" },
        { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference" },
    },
}
