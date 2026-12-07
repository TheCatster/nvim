return {
    -- Motion
    {
        url = "https://codeberg.org/andyg/leap.nvim",
        dependencies = { "tpope/vim-repeat" },
        -- Same keys the old `add_default_mappings()` created
        keys = {
            { "s", "<Plug>(leap-forward)", mode = { "n", "x" }, desc = "Leap Forward" },
            { "S", "<Plug>(leap-backward)", mode = { "n", "x" }, desc = "Leap Backward" },
            { "z", "<Plug>(leap-forward)", mode = "o", desc = "Leap Forward" },
            { "Z", "<Plug>(leap-backward)", mode = "o", desc = "Leap Backward" },
            { "x", "<Plug>(leap-forward-next-to)", mode = "o", desc = "Leap Forward Till" },
            { "X", "<Plug>(leap-backward-next-to)", mode = "o", desc = "Leap Backward Till" },
            { "gs", "<Plug>(leap-from-window)", mode = "n", desc = "Leap From Window" },
        },
    },

    -- Harpoon 2
    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {},
        keys = function()
            local function harpoon()
                return require("harpoon")
            end
            local keys = {
                { "<leader>ha", function() harpoon():list():add() end, desc = "Add File" },
                { "<leader>hr", function() harpoon():list():remove() end, desc = "Remove File" },
                {
                    "<leader>he",
                    function()
                        harpoon().ui:toggle_quick_menu(harpoon():list())
                    end,
                    desc = "Harpoon Menu",
                },
                { "<leader>hn", function() harpoon():list():next() end, desc = "Next File" },
                { "<leader>hp", function() harpoon():list():prev() end, desc = "Previous File" },
            }
            for i = 1, 3 do
                table.insert(keys, {
                    "<leader>h" .. i,
                    function()
                        harpoon():list():select(i)
                    end,
                    desc = "File " .. i,
                })
            end
            return keys
        end,
    },

    -- Yank history (replaces neoclip; persisted in shada, picker on <leader>fc)
    {
        "gbprod/yanky.nvim",
        event = "VeryLazy",
        dependencies = { "folke/snacks.nvim" },
        opts = { ring = { storage = "shada" } },
    },

    {
        "mbbill/undotree",
        cmd = "UndotreeToggle",
        keys = { { "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Undo Tree" } },
    },

    -- Git
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            on_attach = function(buf)
                local gs = require("gitsigns")
                local function map(lhs, rhs, desc)
                    vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
                end
                map("]h", function() gs.nav_hunk("next") end, "Next Hunk")
                map("[h", function() gs.nav_hunk("prev") end, "Previous Hunk")
                map("<leader>gp", gs.preview_hunk, "Preview Hunk")
                map("<leader>gb", gs.blame_line, "Blame Line")
            end,
        },
    },
    {
        "NeogitOrg/neogit",
        cmd = "Neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
        },
        opts = {},
        keys = { { "<leader>gs", "<cmd>Neogit<CR>", desc = "Neogit" } },
    },

    -- Icons in netrw
    { "prichrd/netrw.nvim", lazy = false, opts = {} },

    { "ThePrimeagen/vim-be-good", cmd = "VimBeGood" },
}
