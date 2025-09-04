vim.pack.add({
    {
        src = 'https://github.com/stevearc/conform.nvim',
        name = 'conform',
    },
    {
        src = 'https://github.com/mason-org/mason.nvim',
        name = 'mason',
    },
    {
        src = 'https://github.com/mason-org/mason-lspconfig.nvim',
        name = 'mason-lspconfig',
    },
    {
        src = 'https://github.com/hrsh7th/cmp-nvim-lsp',
        name = 'cmp-nvim-lsp',
    },
    {
        src = 'https://github.com/hrsh7th/cmp-buffer',
        name = 'cmp-buffer',
    },
    {
        src = 'https://github.com/hrsh7th/cmp-path',
        name = 'cmp-path',
    },
    {
        src = 'https://github.com/hrsh7th/cmp-cmdline',
        name = 'cmp-cmdline',
    },
    {
        src = 'https://github.com/hrsh7th/nvim-cmp',
        name = 'nvim-cmp',
    },
    {
        src = 'https://github.com/L3MON4D3/LuaSnip',
        name = 'LuaSnip',
    },
    {
        src = 'https://github.com/saadparwaiz1/cmp_luasnip',
        name = 'cmp_luasnip',
    },
    {
        src = 'https://github.com/j-hui/fidget.nvim',
        name = 'fidget',
    },
    {
        src = 'https://github.com/neovim/nvim-lspconfig',
        name = 'nvim-lspconfig',
    },
})

require('conform').setup({
    formatters_by_ft = {}
})

local cmp = require('cmp')
local cmp_lsp = require('cmp_nvim_lsp')
local capabilities = vim.tbl_deep_extend(
    'force',
    {},
    vim.lsp.protocol.make_client_capabilities(),
    cmp_lsp.default_capabilities()
)

require('fidget').setup({})
require('mason').setup()
require('mason-lspconfig').setup({
    ensure_installed = {
        'lua_ls',
        'rust_analyzer',
        'zls',
        'clangd',
        'omnisharp',
        'pylsp',
    },
    handlers = {
        function(server_name)
            require('lspconfig')[server_name].setup {
                capabilities = capabilities
            }
        end,
        zls = function()
            local lspconfig = require('lspconfig')
            lspconfig.zls.setup({
                root_dir = lspconfig.util.root_pattern('.git', 'build.zig', 'zls.json'),
                settings = {
                    zls = {
                        enable_inlay_hints = true,
                        enable_snippets = true,
                        warn_style = true,
                    },
                },
            })
            vim.g.zig_fmt_parse_errors = 0
            vim.g.zig_fmt_autosave = 0
        end,
        ['lua_ls'] = function()
            local lspconfig = require('lspconfig')
            lspconfig.lua_ls.setup {
                capabilities = capabilities,
                settings = {
                    Lua = {
                        format = {
                            enable = true,
                            defaultConfig = {
                                indent_style = 'space',
                                indent_size = '2',
                            }
                        },
                    }
                }
            }
        end,
    },
})

local cmp_select = { behavior = cmp.SelectBehavior.Select }

cmp.setup({
    snippet = {
        expand = function(args)
            require('LuaSnip').lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
        ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
        ['<C-y>'] = cmp.mapping.confirm({ select = true }),
        ['<C-Space>'] = cmp.mapping.complete(),
    }),
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'LuaSnip' },
    }, {
        { name = 'buffer' },
    })
})

vim.diagnostic.config({
    float = {
        focusable = false,
        style = 'minimal',
        border = 'rounded',
        source = 'always',
        header = '',
        prefix = '',
    },
})
