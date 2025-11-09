return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		signs = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "" },
			topdelete = { text = "" },
			changedelete = { text = "" },
			untracked = { text = "" },
		},

		current_line_blame = true,
		current_line_blame_opts = {
			delay = 500,
			virt_text_pos = "eol",
		},

		on_attach = function(bufnr)
			local gs = package.loaded.gitsigns

			local function map(mode, lhs, rhs, desc)
				vim.keymap.set(mode, lhs, rhs, {
					buffer = bufnr,
					desc = desc,
					noremap = true,
					silent = true,
				})
			end

			-- Navegação entre hunks
			map("n", "]g", function()
				if vim.wo.diff then
					return "]g"
				end
				vim.schedule(gs.next_hunk)
			end, "Next Hunk")

			map("n", "[g", function()
				if vim.wo.diff then
					return "[g"
				end
				vim.schedule(gs.prev_hunk)
			end, "Prev Hunk")

			-- Ações com hunks
			map({ "n", "v" }, "<leader>hs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
			map({ "n", "v" }, "<leader>hr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
			map("n", "<leader>hu", gs.undo_stage_hunk, "Undo Stage Hunk")
			map("n", "<leader>hp", gs.preview_hunk, "Preview Hunk")
			map("n", "<leader>hb", function()
				gs.blame_line({ full = true })
			end, "Blame Line")

			-- Toggle visualização
			map("n", "<leader>td", gs.toggle_deleted, "Toggle Deleted")
		end,
	},
}
