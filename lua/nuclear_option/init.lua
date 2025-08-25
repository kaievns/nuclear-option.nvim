-- lua/nuclear_option/init.lua
local reset_everything = require("nuclear_option.util.reset")
local layouts = require("nuclear_option.util.layout")
local remap = require("nuclear_option.util.mapper")

local system_mappings = require("nuclear_option.mappings.system")
local navigation_mappings = require("nuclear_option.mappings.navigation")
local editing_mappings = require("nuclear_option.mappings.editing")

local M = {}

function M.setup(options)
  options = vim.tbl_deep_extend("force", {
    silent = true,
    noremap = true,
    layout = "qwerty", -- "qwerty" | "halmak" ... or a definition table
    nuke_everything = true,
  }, options or {})

  if options.nuke_everything then
    reset_everything()
  end

  if type(options.layout) == "string" then
    layout = layouts.load(options.layout)
  else
    layout = layouts.init(options.layout)
  end

  remap(layout, system_mappings)
  remap(layout, navigation_mappings)
  remap(layout, editing_mappings)

  return M
end

return M