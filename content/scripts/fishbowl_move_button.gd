extends TextureButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if texture_normal:
		var image: Image = texture_normal.get_image()
		var bitmap: BitMap = BitMap.new()
		bitmap.create_from_image_alpha(image)
		texture_click_mask = bitmap
	
	button_down.connect(on_button_down)
	button_up.connect(on_button_up)
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)
	
func on_button_down():
	get_window().start_drag()
	
func on_button_up():
	pass
	#get_window().

func on_mouse_entered():
	Global.show_tooltip.emit(Global.tooltip_type.MOVE_WIN)

func on_mouse_exited():
	Global.hide_tooltip.emit()
