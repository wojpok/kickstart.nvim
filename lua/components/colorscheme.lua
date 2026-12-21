vim.o.termguicolors = true

vim.pack.add { gh 'loctvl842/monokai-pro.nvim' }
vim.pack.add { gh 'folke/tokyonight.nvim' }

require('monokai-pro').setup { filter = 'pro' }
require('tokyonight').setup {
    styles = {
        comments = { italic = false }, -- Disable italics in comments
    },
}

vim.cmd.colorscheme 'monokai-pro'
