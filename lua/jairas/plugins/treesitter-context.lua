return {
	"nvim-treesitter/nvim-treesitter-context",
	event = "BufReadPost",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		require("treesitter-context").setup({
			enable = true, -- ativa o plugin
			max_lines = 3, -- máximo de linhas fixadas (pra não ocupar muito)
			trim_scope = "outer", -- mostra o escopo mais externo (ex: função → classe)
			mode = "cursor", -- atualiza com base na posição do cursor
			separator = nil, -- pode por "─" se quiser dividir
			zindex = 20, -- prioridade de exibição
			on_attach = nil, -- só ativa quando o LSP estiver rodando
		})
	end,
}
