return {
	"obsidian-nvim/obsidian.nvim",
	version = "*",
	ft = "markdown",
	dependencies = {
		"folke/snacks.nvim",
	},
	opts = {
		workspaces = {
			{ name = "notes", path = "~/notes" },
		},
		legacy_commands = false,
		ui = { enable = false },
		picker = { name = "snacks.pick" },
	},
}
