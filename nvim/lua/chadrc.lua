-- NvChad UI configuration. Structure mirrors NvChad/ui's lua/nvconfig.lua.
-- Edit the theme / options here; :Shift+H toggles onedark <-> one_light.

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "onedark",
	transparency = false,
	theme_toggle = { "onedark", "one_light" },

	-- Extra base46 integrations for plugins in init.lua.
	integrations = {
		"flash",
		"gitsigns",
		"neogit",
		"render-markdown",
		"tiny-inline-diagnostic",
		"todo",
	},

	hl_override = {
		Comment = { italic = true },
		["@comment"] = { italic = true },
	},
}

M.ui = {
	statusline = {
		enabled = true,
		theme = "default", -- default / vscode / vscode_colored / minimal
		separator_style = "default", -- default / round / block / arrow
	},
	tabufline = {
		enabled = true,
		lazyload = true,
	},
}

M.nvdash = {
	load_on_startup = true,
	buttons = {
		{ txt = "  Find File", keys = "f", cmd = "lua require('fzf-lua').files()" },
		{ txt = "󰈚  Recent Files", keys = "r", cmd = "lua require('fzf-lua').oldfiles()" },
		{ txt = "󰈭  Find Word", keys = "g", cmd = "lua require('fzf-lua').live_grep()" },
		{ txt = "󰉿  Buffers", keys = "b", cmd = "lua require('fzf-lua').buffers()" },
		{ txt = "󰓏  Themes", keys = "t", cmd = "lua require('nvchad.themes').open()" },
		{ txt = "  Mappings", keys = "c", cmd = "NvCheatsheet" },
		{ txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
		{
			txt = function()
				local v = vim.version()
				return "  Neovim " .. v.major .. "." .. v.minor .. "." .. v.patch
			end,
			hl = "NvDashFooter",
			no_gap = true,
			content = "fit",
		},
		{ txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
	},
}

M.lsp = { signature = true }
M.cheatsheet = { theme = "grid" }
M.colorify = { enabled = true }

return M
