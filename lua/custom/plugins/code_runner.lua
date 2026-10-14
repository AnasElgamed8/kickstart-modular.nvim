vim.pack.add {
  'https://github.com/CRAG666/code_runner.nvim',
}

require('code_runner').setup {
  filetype = {
    java = {
      'cd $dir &&',
      'javac $fileName &&',
      'java $fileNameWithoutExt',
    },
    python = 'python3 -u',
    go = {
      'cd $dir &&',
      'go run .',
    },
    typescript = 'deno run',
    rust = {
      'cd $dir &&',
      'rustc $fileName &&',
      '$dir/$fileNameWithoutExt',
    },
    c = 'cd $dir && gcc $fileName -o /tmp/$fileNameWithoutExt && /tmp/$fileNameWithoutExt',
    cs = 'cd $dir && dotnet run',
  },
}

vim.keymap.set('n', '<leader>rr', ':RunCode<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>rf', ':RunFile<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>rft', ':RunFile tab<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>rp', ':RunProject<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>rc', ':RunClose<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>crf', ':CRFiletype<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<leader>crp', ':CRProjects<CR>', { noremap = true, silent = false })
