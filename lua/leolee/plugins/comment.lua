vim.pack.add({
    {
        src = 'https://github.com/numToStr/Comment.nvim',
        name = 'Comment',
    },
})

local comment = require('Comment')
comment.setup({
    ignore = '^$',
})
