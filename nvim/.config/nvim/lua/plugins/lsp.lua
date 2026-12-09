return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "saghen/blink.cmp",
        "j-hui/fidget.nvim",
        "ziglang/zig.vim",
    },

    config = function()
        local capabilities = require("blink.cmp").get_lsp_capabilities()

        vim.filetype.add({
            extension = {
                gotmpl = "gotmpl",
                asm = "asm",
            },
        })

        require("mason").setup()
        require("fidget").setup()

        local servers = {
            "asm_lsp",
            "bashls",
            "basedpyright",
            "clangd",
            "cssls",
            "gopls",
            "html",
            "jdtls",
            "jsonls",
            "lua_ls",
            "marksman",
            "ruff",
            "sqls",
            "taplo",
            "ts_ls",
            "yamlls",
            "zls",
        }

        require("mason-lspconfig").setup({
            ensure_installed = servers,
            automatic_enable = false,
        })

        vim.lsp.config("*", {
            capabilities = capabilities,
        })

        -- Lua
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    runtime = {
                        version = "LuaJIT",
                    },
                    diagnostics = {
                        globals = { "vim" },
                    },
                    workspace = {
                        checkThirdParty = false,
                        library = vim.api.nvim_get_runtime_file("", true),
                    },
                    telemetry = {
                        enabled = false,
                    },
                },
            },
        })

        -- Go
        vim.lsp.config("gopls", {
            settings = {
                gopls = {
                    gofumpt = true,
                    staticcheck = true,
                    analyses = {
                        unusedparams = true,
                        shadow = true,
                    },
                    hints = {
                        assignVariableTypes = true,
                        compositeLiteralFields = true,
                        constantValues = true,
                        functionTypeParameters = true,
                        parameterNames = true,
                        rangeVariableTypes = true,
                    },
                },
            },
        })

        -- Python
        vim.lsp.config("basedpyright", {
            settings = {
                basedpyright = {
                    analysis = {
                        typeCheckingMode = "standard",
                        autoImportCompletions = true,
                        diagnosticMode = "openFilesOnly",
                    },
                },
            },
        })

        -- Python linting
        vim.lsp.config("ruff", {
            init_options = {
                settings = {
                    lineLength = 88,
                },
            },
        })

        -- Zig
        vim.lsp.config("zls", {
            settings = {
                zls = {
                    enable_inlay_hints = true,
                    enable_snippets = true,
                    enable_argument_placeholders = false,
                    warn_style = true,
                },
            },
        })

        -- Assembly
        vim.lsp.config("asm_lsp", {
            filetypes = { "asm" },
        })

        vim.lsp.enable(servers)

        -- Diagnostics
        vim.diagnostic.config({
            virtual_text = {
                spacing = 4,
                prefix = "●",
            },
            signs = true,
            underline = true,
            update_in_insert = false,
            severity_sort = true,
            float = {
                border = "rounded",
                source = "if_many",
                header = "",
                prefix = "",
            },
        })

        -- NASM specific highlighting
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "asm",
            callback = function(args)
                vim.b[args.buf].asmsyntax = "nasm"
                vim.cmd("setlocal syntax=nasm")
            end,
        })

        -- LSP keymap
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local opts = {
                    buffer = args.buf,
                    silent = true,
                }

                local map = vim.keymap.set

                -- Navigation
                map("n", "gd", vim.lsp.buf.definition, opts)
                map("n", "gD", vim.lsp.buf.declaration, opts)
                map("n", "gr", vim.lsp.buf.references, opts)
                map("n", "gi", vim.lsp.buf.implementation, opts)

                -- Documentation
                map("n", "K", vim.lsp.buf.hover, opts)
                map("i", "<C-h>", vim.lsp.buf.signature_help, opts)

                -- Code actions
                map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                map("n", "<leader>rn", vim.lsp.buf.rename, opts)

                -- Diagnostics
                map("n", "<leader>d", vim.diagnostic.open_float, opts)
                map("n", "[d", vim.diagnostic.goto_prev, opts)
                map("n", "]d", vim.diagnostic.goto_next, opts)


                -- Toggle Diagnostics
                map("n", "<leader>td", function()
                    local enabled = vim.b.__diag_enabled
                    if enabled == nil then enabled = true end
                    vim.b.__diag_enabled = not enabled
                    local v = not enabled
                    vim.diagnostic.config({
                        signs = v,
                        virtual_text = v,
                        underline = v,
                    })
                end, { desc = "Toggle LSP Diagnostics" })

                -- Inlay hints
                map("n", "<leader>uh", function()
                    local enabled =
                        vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf })

                    vim.lsp.inlay_hint.enable(not enabled, {
                        bufnr = args.buf,
                    })
                end, opts)
            end,
        })

        vim.g.asmsyntax = "nasm"
        vim.g.zig_fmt_parse_errors = 0
        vim.g.zig_fmt_autosave = 0
    end,
}
