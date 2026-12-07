return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        lazy = false,
        config = function()
            require("catppuccin").setup({
                flavour = "frappe", -- latte, frappe, macchiato, mocha
                show_end_of_buffer = false,
                styles = {
                    comments = { "italic" },
                    conditionals = { "italic" },
                },
                auto_integrations = true, -- theme every installed plugin it knows
            })
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = { theme = "catppuccin-nvim", globalstatus = true },
        },
    },

    { "nvim-tree/nvim-web-devicons", lazy = true, opts = {} },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            replace = {
                key = {
                    { "<Space>", "SPC" },
                    { "<CR>",    "RET" },
                    { "<Tab>",   "TAB" },
                    function(key)
                        return require("which-key.view").format(key)
                    end,
                },
            },
            spec = {
                { "<leader>f", group = "find" },
                { "<leader>c", group = "lsp" },
                { "<leader>d", group = "debug" },
                { "<leader>g", group = "git" },
                { "<leader>h", group = "harpoon" },
                { "<leader>o", group = "obsidian" },
            },
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Keymaps",
            },
        },
    },

    {
        "catgoose/nvim-colorizer.lua",
        event = { "BufReadPost", "BufNewFile" },
        opts = {
            options = { parsers = { css = true } },
        },
    },

    {
        "folke/todo-comments.nvim",
        event = { "BufReadPost", "BufNewFile" },
        cmd = { "TodoTrouble", "TodoLocList", "TodoQuickFix" },
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {},
        keys = {
            {
                "<leader>ct",
                function()
                    require("todo-comments").jump_next()
                end,
                desc = "Next Todo Comment",
            },
            {
                "<leader>ft",
                function()
                    Snacks.picker.todo_comments()
                end,
                desc = "Find Todos",
            },
        },
    },
}
