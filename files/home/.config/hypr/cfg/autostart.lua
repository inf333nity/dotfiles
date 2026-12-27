---------------------------------------------
------------------Autostart------------------
---------------------------------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("librewolf")
	hl.exec_cmd("xrdb -merge /home/pd/.Xresources")
end)
