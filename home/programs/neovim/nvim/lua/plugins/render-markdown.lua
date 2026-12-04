return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "markdown.mdx" },
	opts = {
		anti_conceal = { enabled = true },
		render_modes = true,
		pipe_table = {
			cell = "raw",
		},
		callout = {
			play = {
				raw = "[!play]",
				rendered = "󰐊 Play",
				highlight = "RenderMarkdownSuccess",
				category = "obsidian",
			},
		},
	},
}
