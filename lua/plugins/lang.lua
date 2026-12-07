return {
    -- Rust (successor to the archived rust-tools.nvim). Lazy by design: it
    -- only does work in Rust buffers, so it must not be lazy-loaded by lazy.nvim.
    {
        "mrcjkb/rustaceanvim",
        version = "^9",
        lazy = false,
        init = function()
            vim.g.rustaceanvim = {
                server = {
                    on_attach = function(_, buf)
                        local function map(lhs, rhs, desc)
                            vim.keymap.set({ "n", "x" }, lhs, rhs, { buffer = buf, desc = desc })
                        end
                        map("<leader>ch", function()
                            vim.cmd.RustLsp({ "hover", "actions" })
                        end, "Hover Actions")
                        map("<leader>ca", function()
                            vim.cmd.RustLsp("codeAction")
                        end, "Code Action")
                        map("<F4>", function()
                            vim.cmd.RustLsp("codeAction")
                        end, "Code Action")
                    end,
                },
            }
        end,
    },
    {
        "saecki/crates.nvim",
        tag = "stable",
        event = "BufRead Cargo.toml",
        opts = {
            -- In-process LSP: completion, hover and code actions in Cargo.toml
            lsp = { enabled = true, actions = true, completion = true, hover = true },
        },
    },

    -- Go
    {
        "ray-x/go.nvim",
        ft = { "go", "gomod" },
        dependencies = { "ray-x/guihua.lua" },
        opts = {},
        build = ':lua require("go.install").update_all_sync()',
    },

    -- LaTeX. vimtex reads its options at startup, so they are set in `init`.
    {
        "lervag/vimtex",
        lazy = false, -- vimtex lazy-loads itself; lazy-loading breaks inverse search
        init = function()
            vim.g.vimtex_syntax_enabled = 0
            vim.g.vimtex_compiler_method = "tectonic"
            vim.g.vimtex_mappings_disable = { ["n"] = { "K" } }
            vim.g.vimtex_quickfix_method = vim.fn.executable("pplatex") == 1 and "pplatex" or "latexlog"
            vim.g.vimtex_view_method = "zathura"
            vim.g.tex_conceal = "abdmg"
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("thecatster_vimtex_conceal", { clear = true }),
                pattern = { "bib", "tex" },
                callback = function()
                    vim.wo.conceallevel = 1
                end,
            })
        end,
    },

    -- Lisp-y REPL integration
    {
        "Olical/conjure",
        ft = { "clojure", "fennel", "python", "julia", "hy" },
        init = function()
            vim.g["conjure#debug"] = true
        end,
        config = function()
            require("conjure.main").main()
            require("conjure.mapping")["on-filetype"]()
        end,
    },

    -- Obsidian (community-maintained fork; the original is unmaintained)
    {
        "obsidian-nvim/obsidian.nvim",
        version = "*",
        cmd = "Obsidian",
        event = {
            "BufReadPre " .. vim.fn.expand("~") .. "/Obsidian/My Vault/**.md",
            "BufNewFile " .. vim.fn.expand("~") .. "/Obsidian/My Vault/**.md",
        },
        ---@module "obsidian"
        ---@type obsidian.config
        opts = {
            legacy_commands = false,
            workspaces = {
                { name = "My Vault", path = "~/Obsidian/My Vault" },
            },
            picker = { name = "snacks.picker" },
        },
        keys = {
            { "<leader>oo", "<cmd>Obsidian open<CR>", desc = "Obsidian Open" },
            { "<leader>on", "<cmd>Obsidian new<CR>", desc = "Obsidian New" },
            { "<leader>of", "<cmd>Obsidian quick_switch<CR>", desc = "Obsidian Quick Switch" },
            { "<leader>os", "<cmd>Obsidian search<CR>", desc = "Obsidian Search" },
            { "<leader>ol", "<cmd>Obsidian follow_link<CR>", desc = "Obsidian Follow Link" },
            { "<leader>ob", "<cmd>Obsidian backlinks<CR>", desc = "Obsidian Backlinks" },
            { "<leader>ot", "<cmd>Obsidian today<CR>", desc = "Obsidian Today" },
            { "<leader>oy", "<cmd>Obsidian yesterday<CR>", desc = "Obsidian Yesterday" },
            { "<leader>op", "<cmd>Obsidian template<CR>", desc = "Obsidian Template" },
            { "<leader>ok", ":Obsidian link<CR>", mode = "x", desc = "Obsidian Link" },
            { "<leader>oa", ":Obsidian link_new<CR>", mode = "x", desc = "Obsidian Link New" },
        },
    },
}
