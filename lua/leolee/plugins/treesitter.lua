vim.pack.add({
    {
        src = 'https://github.com/nvim-treesitter/nvim-treesitter',
        name = 'nvim-treesitter',
        version = 'main',
    },
})

local treesitter = require('nvim-treesitter')

treesitter.setup {
    install_dir = vim.fn.stdpath('data') .. '/site'
}

treesitter.install {
    'bash',
    'c',
    'cpp',
    'c_sharp',
    'zig',
    'rust',
    'python',
    'javascript',
    'html',
    'css',
    'editorconfig',
    'glsl',
    'hlsl',
    'json',
    'lua',
    'markdown_inline',
    'sql',
    'typescript',
    'xml',
    'yaml',
}

vim.api.nvim_create_autocmd('PackChanged', {
    desc = 'Handle nvim-treesitter updates',
    group = vim.api.nvim_create_augroup('nvim-treesitter-pack-changed-update-handler', { clear = true }),
    callback = function(event)
        if event.data.kind == 'update' then
            vim.notify('nvim-treesitter updated, running TSUpdate...', vim.log.levels.INFO)
            local ok = pcall(vim.cmd, 'TSUpdate')
            if ok then
                vim.notify('TSUpdate completed successfully!', vim.log.levels.INFO)
            else
                vim.notify('TSUpdate command not available yet, skipping', vim.log.levels.WARN)
            end
        end
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = { '<filetype>' },
    callback = function()
        vim.treesitter.start()
        vim.wo.foldepxr = 'v:lua.vim.treesitter.foldexpr()'
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
})
