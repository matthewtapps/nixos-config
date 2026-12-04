return {
	"matthewtapps/transclude.nvim",
	dir = vim.fn.stdpath("config") .. "/localplugins/transclude.nvim",
	ft = { "markdown", "markdown.mdx" },
	opts = {},
	keys = {
		{ "<leader>me", "<cmd>Transclude toggle<cr>", desc = "Toggle embeds (transclusion)" },
	},
}
