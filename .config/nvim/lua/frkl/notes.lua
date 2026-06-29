vim.g.markview_blink_loaded = true

local M = {}

M.specs = {
	-- notes
	-- "https://github.com/nvim-neorg/neorg",
	-- "https://github.com/OXY2DEV/markview.nvim",
    --
	{ src = "https://github.com/obsidian-nvim/obsidian.nvim", version = vim.version.range("*") },
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
}

M.markview_setup = function ()
	require("markview").setup({
		preview = {
			icon_provider = "mini",
		},
	})

    vim.api.nvim_set_keymap("n", "<leader>nmp", "<CMD>Markview<CR>", { desc = "Toggles `markview` previews globally." });
    vim.api.nvim_set_keymap("i", "<C-b>", "<CMD>Markview HybridToggle<CR>", { desc = "Toggles `hybrid mode` globally." });
    vim.api.nvim_set_keymap("n", "<leader>nms", "<CMD>Markview linewiseToggle<CR>", { desc = "Toggles `line-wise` hybrid mode." });
end

M.setup = function()
    require('render-markdown').setup({
        completions = { lsp = { enabled = true } },
    })
end

return M
