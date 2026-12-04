return {
	"dhruvasagar/vim-table-mode",
	ft = { "markdown", "markdown.mdx" },
	init = function()
		vim.g.table_mode_corner = "|"
		vim.g.table_mode_map_prefix = "<Leader>m"
		vim.g.table_mode_toggle_map = "m"
		vim.g.table_mode_realign_map = "<Leader>mr"
	end,
}
