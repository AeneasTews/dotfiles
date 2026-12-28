-- ols: https://github.com/DanielGavin/ols
-- Per-project settings (collections, checker args, ...) go in an ols.json at
-- the project root; the options below are only the editor-side defaults.
---@type vim.lsp.Config
return {
  cmd = { 'ols' },
  filetypes = { 'odin' },
  root_markers = { 'ols.json', '.git' },
  init_options = {
    enable_format = true,
    enable_snippets = true,
    enable_inlay_hints = true,
    enable_references = true,
    enable_document_symbols = true,
    enable_hover = true,
  },
}
