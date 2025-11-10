return {
    "nvim-java/nvim-java",
    ft = { "java" },
    config = function()
        local keymap = vim.keymap
        local opts = { noremap = true, silent = true }

        -- Java-specific keymaps (only active for Java files)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "java",
            callback = function()
                -- Java project management
                opts.desc = "Clean workspace"
                keymap.set("n", "<leader>jc", "<cmd>JavaBuildCleanWorkspace<CR>", opts)

                opts.desc = "Run main class"
                keymap.set("n", "<leader>jr", "<cmd>JavaRunnerRunMain<CR>", opts)

                opts.desc = "Stop main class"
                keymap.set("n", "<leader>js", "<cmd>JavaRunnerStopMain<CR>", opts)

                opts.desc = "Toggle logs"
                keymap.set("n", "<leader>jl", "<cmd>JavaRunnerToggleLogs<CR>", opts)

                -- Java test commands
                opts.desc = "Run test method"
                keymap.set("n", "<leader>jtm", "<cmd>JavaTestRunCurrentMethod<CR>", opts)

                opts.desc = "Run test class"
                keymap.set("n", "<leader>jtc", "<cmd>JavaTestRunCurrentClass<CR>", opts)

                opts.desc = "Debug test method"
                keymap.set("n", "<leader>jtdm", "<cmd>JavaTestDebugCurrentMethod<CR>", opts)

                opts.desc = "Debug test class"
                keymap.set("n", "<leader>jtdc", "<cmd>JavaTestDebugCurrentClass<CR>", opts)

                -- Java debugging
                opts.desc = "Start debug"
                keymap.set("n", "<leader>jdd", "<cmd>JavaDebugStart<CR>", opts)

                -- Java refactoring (using nvim-java-refactor)
                opts.desc = "Extract variable"
                keymap.set("n", "<leader>jev", "<cmd>JavaRefactorExtractVariable<CR>", opts)

                opts.desc = "Extract method"
                keymap.set("n", "<leader>jem", "<cmd>JavaRefactorExtractMethod<CR>", opts)

                opts.desc = "Extract constant"
                keymap.set("n", "<leader>jec", "<cmd>JavaRefactorExtractConstant<CR>", opts)

                -- Java DAP (Debug Adapter Protocol)
                opts.desc = "Java DAP setup"
                keymap.set("n", "<leader>jds", function()
                    require('java').dap()
                end, opts)
            end,
        })
    end,
}