

-- Plugin specifications
-- Neovim 0.11.6 | lazy.nvim

return {
    -- =========================================================
    -- SHARED DEPENDENCIES
    -- =========================================================
    {
        "nvim-lua/plenary.nvim",
        lazy = true,
    },

    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
    },

    -- =========================================================
    -- FILE EXPLORER
    -- =========================================================
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        cmd = {
            "NvimTreeToggle",
            "NvimTreeFocus",
            "NvimTreeFindFile",
        },
        keys = {
            {
                "<leader>e",
                "<cmd>NvimTreeToggle<CR>",
                desc = "Toggle file explorer",
            },
            {
                "<leader>E",
                "<cmd>NvimTreeFindFile<CR>",
                desc = "Reveal current file",
            },
        },
        opts = {
            renderer = {
                group_empty = true,
                indent_width = 2,
                indent_markers = {
                    enable = true,
                    inline_arrows = true,
                    icons = {
                        corner = "└",
                        edge = "│",
                        item = "│",
                        bottom = "─",
                        none = " ",
                    },
                },
            },
        },
    },

    -- =========================================================
    -- FLOATING TERMINAL
    -- =========================================================
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup({
                size = 20,
                direction = "float",
                float_opts = {
                    border = "curved",
                },
            })
        end,
    },

    -- =========================================================
    -- TELESCOPE
    -- =========================================================
    {
        "nvim-telescope/telescope.nvim",
        branch = "0.1.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        cmd = "Telescope",
        keys = {
            {
                "<leader>ff",
                "<cmd>Telescope find_files<CR>",
                desc = "Find files",
            },
            {
                "<leader>fg",
                "<cmd>Telescope live_grep<CR>",
                desc = "Search project text",
            },
            {
                "<leader>fb",
                "<cmd>Telescope buffers<CR>",
                desc = "Find open buffers",
            },
            {
                "<leader>fr",
                "<cmd>Telescope oldfiles<CR>",
                desc = "Recent files",
            },
        },
        opts = {},
    },

    -- =========================================================
    -- STATUS LINE
    -- =========================================================
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        event = "VeryLazy",
        opts = {
            options = {
                icons_enabled = true,
                theme = "auto",
                globalstatus = true,
                section_separators = "",
                component_separators = "",
            },
        },
        config = function(_, opts)
            require("lualine").setup(opts)

            -- Transparent statusline
            local function transparent_statusline()

                -- Native Neovim statusline
                vim.api.nvim_set_hl(0, "StatusLine", {
                    bg = "NONE",
                })

                vim.api.nvim_set_hl(0, "StatusLineNC", {
                    bg = "NONE",
                })

                -- Lualine generated highlight groups
                local highlights = vim.api.nvim_get_hl(0, {})

                for name, _ in pairs(highlights) do
                    if name:match("^lualine_") then
                        local hl = vim.api.nvim_get_hl(0, {
                            name = name,
                            link = false,
                        })

                        -- Preserve foreground and text attributes
                        hl.bg = "NONE"

                        vim.api.nvim_set_hl(0, name, hl)
                    end
                end
            end

            -- Apply transparency
            transparent_statusline()

            -- Reapply after colorscheme changes
            vim.api.nvim_create_autocmd("ColorScheme", {
                callback = transparent_statusline,
            })
        end,
    },

    -- =========================================================
    -- GIT SIGNS
    -- =========================================================
    {
        "lewis6991/gitsigns.nvim",
        event = {
            "BufReadPre",
            "BufNewFile",
        },
        opts = {},
    },

    -- =========================================================
    -- WHICH-KEY
    -- =========================================================
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            delay = 300,
            spec = {
                {
                    "<leader>f",
                    group = "find",
                },
            },
        },
    },

    -- =========================================================
    -- AUTO PAIRS
    -- =========================================================
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = function()
            require("nvim-autopairs").setup({})
        end,
        opts = {},
    },

    -- =========================================================
    -- TREESITTER
    -- Keep master branch for your current Neovim setup.
    -- =========================================================
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "lua",
                    "python",
                    "java",
                    "c",
                    "cpp",
                    "vim",
                    "vimdoc",
                    "query",
                },
                highlight = {
                    enable = true,
                },
            })
        end,
    },

    -- =========================================================
    -- BLINK.CMP: COMPLETION
    -- =========================================================
    {
        "saghen/blink.cmp",
        version = "1.*",
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        opts = {
            keymap = {
                preset = "default",
            },
            completion = {
                documentation = {
                    auto_show = true,
                },
            },
            sources = {
                default = {
                    "lsp",
                    "path",
                    "snippets",
                    "buffer",
                },
            },
        },
    },

    -- =========================================================
    -- LSP AND LANGUAGE SERVERS
    -- =========================================================
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            require("mason").setup()

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "pyright",
                    "lua_ls",
                    "jdtls",
                    "clangd",
                },
                automatic_enable = false,
            })

            local capabilities =
                require("blink.cmp").get_lsp_capabilities()

            -- Python
            vim.lsp.config("pyright", {
                capabilities = capabilities,
            })

            -- Lua
            vim.lsp.config("lua_ls", {
                capabilities = capabilities,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = {
                                "vim",
                            },
                        },
                        workspace = {
                            library = {
                                vim.env.VIMRUNTIME,
                            },
                        },
                    },
                },
            })

            -- Java
            vim.lsp.config("jdtls", {
                capabilities = capabilities,
            })

            -- C and C++
            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })

            -- Enable the configured servers
            vim.lsp.enable({
                "pyright",
                "lua_ls",
                "jdtls",
                "clangd",
            })

            -- Diagnostic display
            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
                severity_sort = true,
                update_in_insert = false,
            })
        end,
    },
}
