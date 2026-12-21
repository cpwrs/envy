vim.keymap.set({ 'n', 'x' }, '<leader>a', function()
  require('opencode').ask('@this: ')
end, { desc = "Ask OpenCode about cursor or selection" })

vim.keymap.set({ 'n', 'x' }, '<leader>s', function()
  require('opencode').select()
end, { desc = "Select an OpenCode action" })

vim.keymap.set({ 'n', 'x' }, 'go', function()
  return require('opencode').operator('@this')
end, { desc = "Send range to OpenCode", expr = true })

vim.keymap.set('n', 'goo', function()
  return require('opencode').operator('@this') .. '_'
end, { desc = "Send line to OpenCode", expr = true })
