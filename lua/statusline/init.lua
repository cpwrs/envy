local line = require('statusline/line')

local components = require('statusline/components')

local contents = {
  components.mode,
  "%l%#StatusOther#:%*%c", -- Cursor position
  components.lsp,
  "%#StatusOther#%q", -- Quickfix indicator
  "%=", -- Align right
  components.path,
  components.permissions,
}

line.setup(contents)
