extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_down.connect(on_button_down)
	button_up.connect(on_button_up)
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)
	
func on_button_down():
	get_window().start_resize(DisplayServer.WINDOW_EDGE_BOTTOM_RIGHT)

func on_button_up():
	pass

func on_mouse_entered():
	Global.show_tooltip.emit(Global.tooltip_type.RESIZE_WIN)

func on_mouse_exited():
	Global.hide_tooltip.emit()
