vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name = ev.data and ev.data.spec and ev.data.spec.name
		local kind = ev.data and ev.data.kind
		if name == "blink.cmp" and (kind == "install" or kind == "update") then
			local ok, blink = pcall(require, "blink.cmp")
			if ok and blink.build then
				blink.build()
			end
		end
	end,
})

return {
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",
	"https://github.com/rafamadriz/friendly-snippets",
	"https://github.com/brenoprata10/nvim-highlight-colors",
	"https://github.com/jsongerber/nvim-px-to-rem",
}
