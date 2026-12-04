return {
	"daliusd/ghlite.nvim",
	config = function()
		require("ghlite").setup({
			debug = false,
			view_split = "vsplit",
			diff_split = "vsplit",
			comment_split = "split",
			open_command = "open",
			keymaps = {
				diff = {
					open_file = "gf",
					open_file_tab = "gt",
					open_file_split = "gs",
					open_file_vsplit = "gv",
					approve = "<C-A>",
				},
				comment = {
					send_comment = "<C-CR>",
				},
				pr = {
					approve = "<C-A>",
				},
			},
		})
	end,
	keys = {
		{ "<leader>gus", ":GHLitePRSelect<cr>", silent = true, desc = "PR Select" },
		{ "<leader>guo", ":GHLitePRCheckout<cr>", silent = true, desc = "PR Checkout" },
		{ "<leader>guv", ":GHLitePRView<cr>", silent = true, desc = "PR View" },
		{ "<leader>guu", ":GHLitePRLoadComments<cr>", silent = true, desc = "PR Load Comments" },
		{ "<leader>gup", ":GHLitePRDiff<cr>", silent = true, desc = "PR Diff" },
		{ "<leader>gul", ":GHLitePRDiffview<cr>", silent = true, desc = "PR Diffview" },
		{ "<leader>gua", ":GHLitePRAddComment<cr>", silent = true, desc = "PR Add comment" },
		{
			"<leader>gua",
			":GHLitePRAddComment<cr>",
			mode = "x",
			silent = true,
			desc = "PR Add comment",
		},
		{ "<leader>guc", ":GHLitePRUpdateComment<cr>", silent = true, desc = "PR Update comment" },
		{ "<leader>gud", ":GHLitePRDeleteComment<cr>", silent = true, desc = "PR Delete comment" },
		{ "<leader>gug", ":GHLitePROpenComment<cr>", silent = true, desc = "PR Open comment" },
	},
}
