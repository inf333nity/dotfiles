-- Full border (existing plugin)
require("full-border"):setup()

-- Allow smart-enter to open multiple selected files at once (e.g. images in imv, videos in mpv)
require("smart-enter"):setup {
	open_multi = true,
}
