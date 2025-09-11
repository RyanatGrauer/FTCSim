extends Control
const c = RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME
const v = RenderingServer.RENDERING_INFO_VIDEO_MEM_USED

@export var show_debug_overlay: bool = true

var FPS             = 0
var draw_calls      = 0
var frame_time      = 0
var video_mem       = 0


@onready var label: Label = $Label

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	if not show_debug_overlay:
		label.text = ""
		return
	FPS = Engine.get_frames_per_second()
	draw_calls = RenderingServer.get_rendering_info(c)
	frame_time = delta
	video_mem = RenderingServer.get_rendering_info(v) / 1024.0 / 1024.0
	
	var data: String = "FPS: %d \nDraw Calls: %d \nFrame Time: %f \nVideo Mem: %f MB" % [
		FPS, 
		draw_calls, 
		frame_time, 
		video_mem]
	
	label.text = data
