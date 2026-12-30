-- A component holds the state for a dynamic part of the statusline
-- It is a table whos first element is a function returning a string (text to display)
-- and second element is an optional list of strings (neovim autocmd events)
local components = {}

-- Read Gitsigns' branch for the window being drawn.
components.git_branch = "%#StatusWarn#%{get(b:, 'gitsigns_head', '')}%*"

-- Translations for the mode component.
local translate_mode = {
  ["n"] = "Normal",
  ["no"] = "Normal",
  ["v"] = "Visual",
  ["V"] = "Visual",
  [""] = "Visual",
  ["s"] = "Select",
  ["S"] = "Select",
  ["\19"] = "Select",
  ["i"] = "Insert",
  ["ic"] = "Insert",
  ["R"] = "Replace",
  ["Rv"] = "Virtual",
  ["c"] = "Command",
  ["r"] = "Prompt",
  ["rm"] = "More",
  ["r?"] = "Confirm",
  ["!"] = "Shell",
  ["t"] = "Terminal",
  ["nt"] = "Terminal",
}

-- Show the editing mode.
components.mode = {
  function()
    local mode = translate_mode[vim.api.nvim_get_mode().mode]
    if mode == nil then mode = "mode" end
    return "%#StatusImportant#" .. string.format("%s", mode) .. "%*"
  end,
  { "ModeChanged" }
}

-- Show the file path, relative to the project root dir.
components.path = {
  function()
    local filename = vim.fn.expand("%:t")
    -- Relative path without the filename and a / at the end
    local relativepath = vim.fn.expand("%:.:h") .. "/"
    return "%M%#StatusOther#" .. relativepath .. "%#StatusImportant#" .. filename .. "%*"
  end,
}

-- Severities and their associated hl for the diagnostics component.
local severities = {
  [vim.diagnostic.severity.ERROR] = "%#StatusError#",
  [vim.diagnostic.severity.WARN] = "%#StatusWarn#",
  [vim.diagnostic.severity.INFO] = "%#StatusInfo#",
  [vim.diagnostic.severity.HINT] = "%#StatusHint#",
}

-- Display diagnostic count by severity.
local function diagnostics()
  local diags = ""
  for sev, hl in pairs(severities) do
    local count = #vim.diagnostic.get(0, { severity = sev })
    if count ~= 0 then
      diags = diags .. hl .. count .. "%#StatusOther#,%*"
    end
  end

  if diags ~= "" then
    diags = "%#StatusOther#(%*" .. string.sub(diags, 1, -4) .. ")%*"
  end
  return diags
end

components.lsp = {
  function()
    local names = vim.tbl_map(function(client)
      return client.name
    end, vim.lsp.get_clients({ bufnr = 0 }))
    return table.concat(names, ", ") .. diagnostics()
  end,
  { "LspAttach", "LspDetach", "DiagnosticChanged" }
}

-- Show file permissions.
components.permissions = {
  function()
    local path = vim.api.nvim_buf_get_name(0)
    local permissions = vim.fn.getfperm(path)
    if permissions == "" then
      return ""
    end

    return "%#StatusOther#(%*" .. permissions .. "%#StatusOther#)%*"
  end
}

return components
