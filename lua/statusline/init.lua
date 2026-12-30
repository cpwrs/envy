local line = require('statusline/line')

local components = require('statusline/components')

-- Keep the custom statusline in quickfix windows.
vim.g.qf_disable_statusline = 1

local contents = {
  components.mode,
  "%c%#StatusOther#:%*%l", -- Column:line
  components.lsp,
  "%#StatusOther#%q", -- Quickfix indicator
  "%=", -- Align right
  components.git_branch,
  components.permissions,
  components.path,
}

line.setup(contents)
