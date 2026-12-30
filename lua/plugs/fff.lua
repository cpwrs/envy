local fff = require('fff')

fff.setup({
  prompt = "> ",
  layout = {
    border = "single",
    prompt_position = "top",
    preview_position = "bottom",
    flex = false,
  },
  hl = {
    normal = "Normal",
    border = "FffBorder",
    git_staged = "GitSignsAdd",
    git_modified = "GitSignsChange",
    git_deleted = "GitSignsDelete",
    git_renamed = "GitSignsChange",
    git_untracked = "GitSignsUntracked",
    git_ignored = "Comment",
    git_sign_staged = "GitSignsAdd",
    git_sign_modified = "GitSignsChange",
    git_sign_deleted = "GitSignsDelete",
    git_sign_renamed = "GitSignsChange",
    git_sign_untracked = "GitSignsUntracked",
    git_sign_ignored = "Comment",
    git_sign_staged_selected = "GitSignsAdd",
    git_sign_modified_selected = "GitSignsChange",
    git_sign_deleted_selected = "GitSignsDelete",
    git_sign_renamed_selected = "GitSignsChange",
    git_sign_untracked_selected = "GitSignsUntracked",
    git_sign_ignored_selected = "Comment",
  },
})

vim.keymap.set('n', '<leader>f', function() fff.find_files() end, { desc = "Fuzzy find files" })
vim.keymap.set('n', '<leader>r', function() fff.live_grep() end, { desc = "Live grep" })
