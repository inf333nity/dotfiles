-- Full border (existing plugin)
require("full-border"):setup()

-- Allow smart-enter to open multiple selected files at once (e.g. images in imv, videos in mpv)
require("smart-enter"):setup {
	open_multi = true,
}

-- Add extra space after icons so wide Nerd Font glyphs don't touch filenames
local old_entity_icon = Entity.icon
function Entity:icon()
	local icon = old_entity_icon(self)
	if not th.icon:match(self._file) then
		return icon
	end
	return ui.Line { icon, " " }
end
