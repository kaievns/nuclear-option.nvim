-- plugin/nuclear-option
if vim.g.nuclear_option_enabled then return end
vim.g.nuclear_option_enabled = true

local ok, mod = pcall(require, "nuclear-option")
if not ok then
  vim.notify("Failed to load nuclear-option: " .. mod, vim.log.levels.ERROR)
  return
end
mod.setup(vim.g.nuclear_option or {})