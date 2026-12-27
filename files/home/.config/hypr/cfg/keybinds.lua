---------------------------------------------
-------------Applications hotkey-------------
---------------------------------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("kitty yazi"))
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))
hl.bind(
	mainMod .. " + SHIFT + CTRL + RETURN",
	hl.dsp.exec_cmd("noctalia msg panel-toggle tadomika_ari/w-engine:w-engine-panel")
)

---------------------------------------------
---------------Noctalia panels---------------
---------------------------------------------

hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
hl.bind(mainMod .. " + CTRL + RETURN", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center audio"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center media"))

---------------------------------------------
--------------------Audio--------------------
---------------------------------------------

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))

hl.bind(mainMod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 1.5"))
hl.bind(mainMod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 1.0"))

---------------------------------------------
----------------Window focus-----------------
---------------------------------------------

hl.bind(mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + UP", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

---------------------------------------------
--------------Window management--------------
---------------------------------------------

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind("SUPER + F", hl.dsp.layout("colresize +conf"))
hl.bind("SUPER + CTRL + F", hl.dsp.layout("expel"))

---------------------------------------------
---------------Window movement---------------
---------------------------------------------

hl.bind(mainMod .. " + bracketleft", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + bracketright", hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.swap({ direction = "down" }))

---------------------------------------------
-----------------Workspaces------------------
---------------------------------------------

for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + CTRL + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + CTRL + A", hl.dsp.window.move({ workspace = "special:magic", follow = false }))
hl.bind(mainMod .. " + A", hl.dsp.workspace.toggle_special("magic"))

---------------------------------------------
------------------Resizing-------------------
---------------------------------------------

hl.bind(mainMod .. " + MINUS", hl.dsp.window.resize({ x = -50, y = 0, relative = true }))
hl.bind(mainMod .. " + EQUAL", hl.dsp.window.resize({ x = 50, y = 0, relative = true }))
hl.bind(mainMod .. " + SHIFT + MINUS", hl.dsp.window.resize({ x = 0, y = -50, relative = true }))
hl.bind(mainMod .. " + SHIFT + EQUAL", hl.dsp.window.resize({ x = 0, y = 50, relative = true }))

---------------------------------------------
-----------------Wallpapers------------------
---------------------------------------------

hl.bind(
	mainMod .. " + SHIFT + 1",
	hl.dsp.exec_cmd("noctalia msg wallpaper-set ~/media/pictures/wallpapers/mountain/wallhaven-1k2p8v_1920x1080.png")
)

hl.bind(
	mainMod .. " + SHIFT + 2",
	hl.dsp.exec_cmd("noctalia msg wallpaper-set ~/media/pictures/wallpapers/slop/ds_mini.jpeg")
)

---------------------------------------------
-----------------Screenshots-----------------
---------------------------------------------

hl.bind("CTRL + SHIFT + 1", hl.dsp.exec_cmd("noctalia msg screenshot-region"))

---------------------------------------------
------------Discord pass-through-------------
---------------------------------------------

hl.bind(
	"CTRL + SHIFT + M",
	hl.dsp.pass({
		window = "class:^(discord)$",
	})
)

for _, btn in ipairs({ "mouse:275", "mouse:276" }) do
	hl.bind(btn, hl.dsp.pass({ window = "class:^(discord)$" }), { non_consuming = true })
end

---------------------------------------------
--------------Power and session--------------
---------------------------------------------

hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind("CTRL + ALT + DELETE", hl.dsp.exit())
