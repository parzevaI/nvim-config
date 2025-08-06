---@type ChadrcConfig
local M = {}

M.ui = {
	theme = "ashes",
  -- transparency = true,

  tabufline = {
    order = { "treeOffset", "buffers", "tabs" }
  },

  statusline = {
    theme = "vscode_colored",
    separator_style = "round",
    overriden_modules = nil,
  },


	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

return M
