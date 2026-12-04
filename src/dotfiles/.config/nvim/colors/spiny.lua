-- spiny: Texas spiny lizard on live oak bark and Hill Country limestone.
-- A palette fed through tokyonight, which supplies the highlight groups and
-- plugin coverage. Keep in step with ~/.config/ghostty/themes/spiny.

local burnt_orange = '#bf5700'

-- tokyonight resolves `style` to the module tokyonight.colors.<style>,
-- checking package.loaded first
package.loaded['tokyonight.colors.spiny'] = {
	bg = '#2b2723', -- live oak bark
	bg_dark = '#24211d',
	bg_dark1 = '#1e1b18',
	bg_highlight = '#38332d',
	fg = '#d8d0bc', -- limestone
	fg_dark = '#b3ab98',
	fg_gutter = '#4a4339',
	comment = '#918878', -- weathered limestone
	dark3 = '#5f574c',
	dark5 = '#9a9284',
	terminal_black = '#857b6c',
	red = '#c87f6e', -- Capitol granite
	red1 = '#d26b56',
	orange = '#c98a52', -- lizard rust
	yellow = '#c9a061', -- caliche
	green = '#a3ab7c', -- live oak leaf
	-- Fields and operators are most of a config file, so they stay limestone
	-- and leave the lizard blue to function calls
	green1 = '#c4b69a', -- fields: tan limestone
	green2 = '#6b7a45',
	teal = '#94b3a8',
	cyan = '#9fb8b3', -- lizard scales
	blue = '#8ea7b5', -- function calls
	blue0 = '#4d6470',
	blue1 = '#7f9aa8', -- types
	blue2 = '#7fa3b3',
	blue5 = '#b3ab98', -- operators, punctuation
	blue6 = '#cfdcd8',
	blue7 = '#3d4a4f',
	magenta = '#a68ab5', -- mountain laurel
	magenta2 = '#c0668c', -- prickly pear
	purple = '#b29ac0',
	git = {
		add = '#8f9a5c',
		change = '#8ea7b5',
		delete = '#c4705a',
	},
}

require('tokyonight').load({
	style = 'spiny',
	on_highlights = function(hl, c)
		hl.CursorLineNr = { fg = burnt_orange, bold = true }
		hl.IncSearch = { bg = burnt_orange, fg = c.bg_dark1 }
		hl.CurSearch = 'IncSearch'
		-- Lua table braces are constructors, magenta by default
		hl['@constructor.lua'] = { fg = c.fg_dark }
	end,
})
vim.g.colors_name = 'spiny'
