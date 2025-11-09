return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		-- Catppuccin Mocha color palette
		local colors = {
			blue = "#89b4fa",
			green = "#a6e3a1",
			violet = "#cba6f7",
			yellow = "#f9e2af",
			red = "#f38ba8",
			text = "#cdd6f4",
			base = "#1e1e2e",
			mantle = "#181825",
			surface0 = "#313244",
			surface1 = "#45475a",
			overlay0 = "#6c7086",
		}

		local my_lualine_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.base, fg = colors.text },
			},
			insert = {
				a = { bg = colors.green, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.base, fg = colors.text },
			},
			visual = {
				a = { bg = colors.violet, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.base, fg = colors.text },
			},
			command = {
				a = { bg = colors.yellow, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.base, fg = colors.text },
			},
			replace = {
				a = { bg = colors.red, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.base, fg = colors.text },
			},
			inactive = {
				a = { bg = colors.surface1, fg = colors.overlay0, gui = "bold" },
				b = { bg = colors.surface1, fg = colors.overlay0 },
				c = { bg = colors.surface1, fg = colors.overlay0 },
			},
		}

		-- configure lualine with modified theme
		lualine.setup({
			options = {
				theme = my_lualine_theme,
			},
			sections = {
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.yellow }, -- Using Catppuccin yellow instead
					},
					{ "encoding" },
					{ "fileformat" },
					{ "filetype" },
				},
			},
		})
	end,
}
