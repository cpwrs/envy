local americano = require('americano')

local p = americano.getPalette()

americano.setup({
  terminal = true,
  minimal = false,
  overrides = {
    -- Add status line highlights for my custom line
    StatusError = { fg = p.red },
    StatusWarn = { fg = p.orange },
    StatusInfo = { fg = p.blue },
    StatusHint = { fg = p.intense_green },
    StatusLine = { fg = p.white, bg = p.grey5 },
    StatusLineNC = { fg = p.white, bg = p.grey6 },
    StatusOther = { fg = p.grey1 },
    StatusImportant = { fg = p.yellow, bold = true },

    FffBorder = { fg = p.grey1, bg = p.black },

    -- Share inline diff highlights between native diffs and Gitsigns.
    DiffText = { bold = true },
    DiffTextAdd = { fg = p.green, bold = true },
    GitSignsChangeInline = { link = "DiffText" },
    GitSignsAddInline = { link = "DiffTextAdd" },
    GitSignsDeleteInline = { fg = p.red, bold = true },
    GitSignsDeleteVirtLnInLine = { link = "GitSignsDeleteInline" },
    GitSignsVirtLnum = { link = "LineNr" },
  }
})

americano.colorscheme()
