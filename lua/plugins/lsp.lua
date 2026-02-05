return {
    {
        "williamboman/mason.nvim",
        config = function ()
            require("mason").setup()
        end
    },
    {
        "williamboman/mason-lspconfig.nvim",
        config = function ()
            -- Añade "texlab" a la lista de instalación automática
            require("mason-lspconfig").setup({
                ensure_installed = {"lua_ls", "texlab"}
            })
        end
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        config = function()
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            
            -- Configuración para Lua
            vim.lsp.config("lua_ls", { capabilities = capabilities })
            vim.lsp.enable("lua_ls")

            -- Configuración para LaTeX (texlab)
            vim.lsp.config("texlab", {
                capabilities = capabilities,
                settings = {
                    texlab = {
                        -- Desactivamos el build del LSP para que VimTeX sea el único encargado
                        build = { executable = "" }, 
                        forwardSearch = { executable = "" },
                    }
                }
            })
            vim.lsp.enable("texlab")

            -- Keymaps globales de LSP
            vim.keymap.set('n','K', vim.lsp.buf.hover, {})
            vim.keymap.set('n','<leader>ca', vim.lsp.buf.code_action, {})
        end
    }
}
