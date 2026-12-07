-- LSP: native `vim.lsp.config` / `vim.lsp.enable` (Neovim 0.11+).
-- nvim-lspconfig only supplies the default server configs; mason installs the
-- servers and mason-lspconfig enables everything it installed.

local servers = {
    "asm_lsp",
    "bashls",
    "clangd",
    "docker_compose_language_service",
    "dockerls",
    "html",
    "jsonls",
    "julials",
    "lua_ls",
    "pyright",
    "rust_analyzer", -- installed by mason, but started by rustaceanvim
    "svls",
    "zls",
}

---@param client vim.lsp.Client
---@param buf integer
local function on_attach(client, buf)
    local function map(mode, lhs, rhs, desc, extra)
        vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = buf, desc = desc }, extra or {}))
    end
    local picker = function(name)
        return function()
            Snacks.picker[name]()
        end
    end

    -- Navigation (fuzzy pickers; jump straight there when there is one result)
    map("n", "gd", picker("lsp_definitions"), "Go To Definition")
    map("n", "gD", picker("lsp_declarations"), "Go To Declaration")
    map("n", "gi", picker("lsp_implementations"), "Go To Implementation")
    map("n", "go", picker("lsp_type_definitions"), "Go To Type Definition")
    map("n", "gr", picker("lsp_references"), "References", { nowait = true })
    map("n", "<leader>cr", picker("lsp_references"), "References")
    map("n", "<leader>cs", picker("lsp_workspace_symbols"), "Workspace Symbol")
    map("n", "<leader>cS", picker("lsp_symbols"), "Document Symbols")

    -- Info
    map("n", "K", vim.lsp.buf.hover, "Hover")
    map("n", "gs", vim.lsp.buf.signature_help, "Signature Help")
    map("i", "<C-h>", vim.lsp.buf.signature_help, "Signature Help")

    -- Actions (rustaceanvim provides grouped code actions for Rust buffers)
    if client.name ~= "rust-analyzer" then
        map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
        map({ "n", "x" }, "<F4>", vim.lsp.buf.code_action, "Code Action")
    end
    map("n", "<leader>cn", vim.lsp.buf.rename, "Rename Symbol")
    map("n", "<F2>", vim.lsp.buf.rename, "Rename Symbol")
    map({ "n", "x" }, "<F3>", function()
        require("conform").format({ async = true })
    end, "Format")

    if client:supports_method("textDocument/inlayHint") then
        map("n", "<leader>cI", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
        end, "Toggle Inlay Hints")
    end
end

return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            { "mason-org/mason.nvim" },
            { "mason-org/mason-lspconfig.nvim" },
            -- Loaded first so its completion capabilities are registered with
            -- vim.lsp.config("*") before any server starts.
            { "saghen/blink.cmp" },
        },
        config = function()
            -- Per-server overrides; merged on top of nvim-lspconfig's defaults.
            vim.lsp.config("clangd", {
                cmd = { "clangd", "--offset-encoding=utf-16" },
            })
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        workspace = { checkThirdParty = false },
                        completion = { callSnippet = "Replace" },
                        hint = { enable = true },
                    },
                },
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("thecatster_lsp_attach", { clear = true }),
                callback = function(ev)
                    local client = vim.lsp.get_client_by_id(ev.data.client_id)
                    if client then
                        on_attach(client, ev.buf)
                    end
                end,
            })

            require("mason-lspconfig").setup({
                ensure_installed = servers,
                automatic_enable = {
                    exclude = { "rust_analyzer" }, -- rustaceanvim owns rust-analyzer
                },
            })
        end,
    },

    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        build = ":MasonUpdate",
        keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
        opts = { ui = { border = "rounded" } },
    },

    -- Format on save (falls back to the LSP formatter, like lsp-zero's
    -- buffer_autoformat did). Add per-filetype formatters as needed.
    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        cmd = "ConformInfo",
        opts = {
            formatters_by_ft = {
                -- lua = { "stylua" },
                -- python = { "ruff_format" },
            },
            default_format_opts = { lsp_format = "fallback" },
            format_on_save = { timeout_ms = 1000 },
        },
    },

    -- Lua LSP knows about the Neovim API and your plugins
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                { path = "snacks.nvim", words = { "Snacks" } },
                "nvim-dap-ui",
            },
        },
    },

    -- Diagnostics / references list
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        opts = {},
        keys = {
            { "<leader>cx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
            { "<leader>cX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
        },
    },

    -- Edit fenced code blocks in their own buffer with full LSP
    {
        "AckslD/nvim-FeMaco.lua",
        cmd = "FeMaco",
        opts = {},
        keys = { { "<leader>cb", "<cmd>FeMaco<cr>", desc = "Edit Codeblock" } },
    },
}
