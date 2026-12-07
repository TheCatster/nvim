return {
    {
        "saghen/blink.cmp",
        version = "1.*", -- prebuilt Rust fuzzy matcher is downloaded for release tags
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = { "L3MON4D3/LuaSnip" },
        ---@module "blink.cmp"
        ---@type blink.cmp.Config
        opts = {
            -- <C-y> accept, <C-n>/<C-p> select, <C-e> close, <C-space> open/docs,
            -- <Tab>/<S-Tab> jump in snippets, <C-k> toggle signature help.
            keymap = { preset = "default" },
            appearance = { nerd_font_variant = "mono" },
            completion = {
                accept = { auto_brackets = { enabled = true } },
                documentation = { auto_show = true, auto_show_delay_ms = 200 },
                menu = { draw = { treesitter = { "lsp" } } },
            },
            signature = { enabled = true },
            snippets = { preset = "luasnip" },
            sources = {
                default = { "lazydev", "lsp", "path", "snippets", "buffer" },
                per_filetype = {
                    -- Conjure exposes REPL completions through omnifunc
                    clojure = { inherit_defaults = true, "omni" },
                    fennel = { inherit_defaults = true, "omni" },
                    hy = { inherit_defaults = true, "omni" },
                },
                providers = {
                    lazydev = {
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        score_offset = 100,
                    },
                },
            },
            cmdline = { enabled = true },
            fuzzy = { implementation = "prefer_rust_with_warning" },
        },
        opts_extend = { "sources.default" },
    },

    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
        lazy = true,
        dependencies = { "rafamadriz/friendly-snippets" },
        config = function()
            require("luasnip").setup({ enable_autosnippets = true })
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },

    {
        "iurimateus/luasnip-latex-snippets.nvim",
        ft = { "tex", "markdown" },
        dependencies = { "L3MON4D3/LuaSnip", "lervag/vimtex" },
        config = function()
            require("luasnip-latex-snippets").setup()
        end,
    },

    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },
}
