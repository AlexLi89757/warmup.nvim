if vim.g.loaded_warmup then return end

vim.g.loaded_warmup = true

vim.api.nvim_create_user_command('Warmup', function() require('warmup').start() end, {
  desc = 'Start Vim warmup exercises',
})
