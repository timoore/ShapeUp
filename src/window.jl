"""
Function to create a pure GLFW window for use with Vulkan
"""
function ViewerWindow(
		;name = "ShapeUp!",
		resolution = standard_screen_resolution(),
		windowhints = GLFW.standard_window_hints(),
		contexthints = [(GLFW.CLIENT_API, GLFW.NO_API)],
		visible = true,
		focus = false,
		fullscreen = false,
		monitor = nothing,
		share = GLFW.Window(C_NULL)
	)
	GLFW.WindowHint(GLFW.VISIBLE, visible)
	GLFW.WindowHint(GLFW.FOCUSED, focus)
	for ch in contexthints
		GLFW.WindowHint(ch[1], ch[2])
	end
	for wh in windowhints
		GLFW.WindowHint(wh[1], wh[2])
	end

	monitor = if monitor == nothing
		GLFW.GetPrimaryMonitor()
	elseif isa(monitor, Integer)
		GLFW.GetMonitors()[monitor]
	elseif isa(monitor, Monitor)
		monitor
	else
		error("Monitor needs to be nothing, int, or GLFW.Monitor. Found: $monitor")
	end

	window = GLFW.CreateWindow(resolution..., String(name), GLFW.Monitor(C_NULL), share)

	if fullscreen
		SetKeyCallback(window, (_1, button, _2, _3, _4) -> begin
			button == KEY_ESCAPE && make_windowed!(window)
		end)
		make_fullscreen!(window, monitor)
	end
	window
end

function viewer()
    window = ViewerWindow(;name = "ShapeUp!", resolution = (1920, 1080),
                          contexthints = [(GLFW.CLIENT_API, GLFW.NO_API)])

    # Loop until the user closes the window
    while !GLFW.WindowShouldClose(window)

	# Render here

	# Poll for and process events
	GLFW.PollEvents()
    end
    GLFW.DestroyWindow(window)
end
