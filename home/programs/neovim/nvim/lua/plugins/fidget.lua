return {
	"j-hui/fidget.nvim",
	opts = {
		notification = {
			window = {
				normal_hl = "Comment",
				winblend = 0,
				border = "none",
				zindex = 45,
				max_width = 0,
				max_height = 0,
				x_padding = 2,
				y_padding = 1,
				align = "bottom",
			},
			view = {
				stack_upwards = true,
			},
		},
		progress = {
			display = {
				done_icon = "✓",
				progress_icon = { pattern = "dots" },
			},
			lsp = {
				progress_ringbuf_size = 0,
			},
		},
	},
}
