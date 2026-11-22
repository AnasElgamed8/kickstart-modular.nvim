vim.pack.add { 'https://github.com/benlubas/molten-nvim' }
vim.g.molten_image_provider = 'image.nvim'

vim.keymap.set('n', '<leader>ip', '<cmd>MoltenInit<cr>', { desc = 'Select a Jupyter kernel', silent = true })
