return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        { "antosha417/nvim-lsp-file-operations", config = true },
        { 'mrcjkb/rustaceanvim', lazy = false },
    },

    config = function()
        -- import cmp-nvim-lsp plugin for capabilities
        local cmp_nvim_lsp = require("cmp_nvim_lsp")

        local on_attach = function (_, _) end

        -- used to enable autocompletion
        local capabilities = cmp_nvim_lsp.default_capabilities()

        -- Change the Diagnostic symbols in the sign column (gutter)
        local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
        for type, icon in pairs(signs) do
            local hl = "DiagnosticSign" .. type
            vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
        end

        -- Use the new vim.lsp.config approach for Neovim 0.11+
        if vim.lsp.config then
            -- HTML Language Server
            vim.lsp.config.html = {
                cmd = { 'vscode-html-language-server', '--stdio' },
                filetypes = { 'html' },
                capabilities = capabilities,
                on_attach = on_attach,
            }

            -- TypeScript Language Server
            vim.lsp.config.ts_ls = {
                cmd = { 'typescript-language-server', '--stdio' },
                filetypes = { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact' },
                root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json' },
                capabilities = capabilities,
                on_attach = on_attach,
                single_file_support = true,
            }

            -- CSS Language Server
            vim.lsp.config.cssls = {
                cmd = { 'vscode-css-language-server', '--stdio' },
                filetypes = { 'css', 'scss', 'less' },
                capabilities = capabilities,
                on_attach = on_attach,
            }

            -- Python Language Server
            vim.lsp.config.jedi_language_server = {
                cmd = { 'jedi-language-server' },
                filetypes = { 'python' },
                capabilities = capabilities,
                on_attach = on_attach,
            }

            -- Lua Language Server
            vim.lsp.config.lua_ls = {
                cmd = { 'lua-language-server' },
                filetypes = { 'lua' },
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            library = {
                                [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                                [vim.fn.stdpath("config") .. "/lua"] = true,
                            },
                        },
                    },
                },
            }

            -- C/C++ Language Server
            vim.lsp.config.clangd = {
                cmd = { 'clangd' },
                filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
                capabilities = capabilities,
                on_attach = on_attach,
            }

            -- Svelte Language Server
            vim.lsp.config.svelte = {
                cmd = { 'svelteserver', '--stdio' },
                filetypes = { 'svelte' },
                capabilities = capabilities,
                on_attach = on_attach,
            }

            -- Markdown Language Server
            vim.lsp.config.marksman = {
                cmd = { 'marksman', 'server' },
                filetypes = { 'markdown' },
                capabilities = capabilities,
                on_attach = function(client, _)
                    client.server_capabilities.hoverProvider = false
                end,
            }
        else
            -- Fallback to old lspconfig for older Neovim versions
            local lspconfig = require("lspconfig")

            lspconfig.html.setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig.ts_ls.setup({
                capabilities = capabilities,
                on_attach = on_attach,
                root_dir = lspconfig.util.root_pattern("package.json"),
                single_file_support = true,
            })

            lspconfig.cssls.setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig.jedi_language_server.setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig.lua_ls.setup({
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            library = {
                                [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                                [vim.fn.stdpath("config") .. "/lua"] = true,
                            },
                        },
                    },
                },
            })

            lspconfig.clangd.setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig.svelte.setup({
                capabilities = capabilities,
                on_attach = on_attach,
                single_file_support = true
            })

            lspconfig.marksman.setup({
                capabilities = capabilities,
                on_attach = function(client, _)
                    client.server_capabilities.hoverProvider = false
                end,
            })
        end
    end,
}