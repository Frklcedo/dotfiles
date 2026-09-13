local colors = require("lua.colorscheme")
local M = {}
function M.debug_notification(text)
    local onesecond = 1000
	hl.notification.create({
		text = tostring(text),
		timeout = onesecond * 2,
        icon = 1,
        color = colors.danger
	})
end

return M
