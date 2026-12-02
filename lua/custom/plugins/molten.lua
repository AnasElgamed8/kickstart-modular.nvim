vim.pack.add { 'https://github.com/benlubas/molten-nvim' }
vim.g.molten_image_provider = 'image.nvim'

vim.keymap.set('n', '<leader>ip', '<cmd>MoltenInit<cr>', { desc = 'Select a Jupyter kernel', silent = true })
vim.keymap.set('n', '<leader>ic', function()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local cursor = vim.api.nvim_win_get_cursor(0)[1]
  local start
  for i = cursor, 1, -1 do
    if lines[i]:match '^# %%%%' then start = i; break end
  end
  if not start then return vim.notify('No # %% cell above cursor', vim.log.levels.WARN) end
  if lines[start]:match '%[markdown%]' then return vim.notify('This is a Markdown cell', vim.log.levels.INFO) end
  local finish = #lines
  for i = start + 1, #lines do
    if lines[i]:match '^# %%%%' then finish = i - 1; break end
  end
  if finish == start then return vim.notify('Cell has no code', vim.log.levels.WARN) end
  vim.fn.MoltenEvaluateRange(start, finish, 1, #lines[finish] + 1)
end, { desc = 'Run current # %% cell', silent = true })
vim.keymap.set('n', '<leader>in', 'o# %%<cr>', { desc = 'Insert a new code cell' })
vim.keymap.set('n', '<leader>im', 'o# %% [markdown]<cr># ', { desc = 'Insert a new Markdown cell' })
vim.keymap.set('n', '<leader>il', '<cmd>MoltenEvaluateLine<cr>', { desc = 'Run line in Jupyter kernel', silent = true })
vim.keymap.set('v', '<leader>ie', ':<C-u>MoltenEvaluateVisual<cr>gv', { desc = 'Run selection in Jupyter kernel', silent = true })
vim.keymap.set('n', '<leader>ir', '<cmd>MoltenReevaluateCell<cr>', { desc = 'Rerun Molten cell', silent = true })
vim.keymap.set('n', '<leader>io', '<cmd>noautocmd MoltenEnterOutput<cr>', { desc = 'Open Molten output', silent = true })
vim.keymap.set('n', '<leader>ix', '<cmd>MoltenInterrupt<cr>', { desc = 'Interrupt Jupyter kernel', silent = true })
