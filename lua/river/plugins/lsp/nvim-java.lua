return {
    'nvim-java/nvim-java',
    ft = { 'java' },
    dependencies = {
        'nvim-java/lua-async-await',
        'nvim-java/nvim-java-refactor',
        'nvim-java/nvim-java-core',
        'nvim-java/nvim-java-test',
        'nvim-java/nvim-java-dap',
        'MunifTanjim/nui.nvim',
        'neovim/nvim-lspconfig',
        'mfussenegger/nvim-dap',
        {
            'williamboman/mason.nvim',
            opts = {
                registries = {
                    'github:nvim-java/mason-registry',
                    'github:mason-org/mason-registry',
                },
            },
        },
    },
    config = function()
        require('java').setup({
            -- Java project root detection
            root_markers = {
                'settings.gradle',
                'settings.gradle.kts',
                'pom.xml',
                'build.gradle',
                'mvnw',
                'gradlew',
                'build.gradle.kts',
                '.git',
            },

            -- Java language server settings
            java_test = {
                enable = true,
            },
            java_debug_adapter = {
                enable = true,
            },
            spring_boot_tools = {
                enable = true,
            },

            -- JDK and runtime configuration
            jdk = {
                auto_install = true,
            },

            notifications = {
                dap = true,
            },
        })
    end,
}