-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Markdown is prose. LazyVim turns on wrap and spell; keep wrap, break lines at word
-- boundaries, and leave spell off (AI review covers it). No format on save: prettier and
-- markdownlint --fix would rewrite the text's formatting (<leader>cf still formats on demand).
-- No completion popup either: blink.cmp's word and snippet suggestions get in the way of prose.
-- Registered after LazyVim's wrap_spell autocmd, so it runs after it.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("markdown_prose", { clear = true }),
  pattern = { "markdown", "markdown.mdx" },
  callback = function(event)
    vim.opt_local.spell = false
    vim.opt_local.linebreak = true
    vim.b[event.buf].autoformat = false
    vim.b[event.buf].completion = false
  end,
})
