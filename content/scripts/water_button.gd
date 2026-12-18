extends TextureButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)
	pressed.connect(on_pressed)
	
	if texture_normal:
		# Get the image from the texture normal
		var image: Image = texture_normal.get_image()
		# Create bitmap
		var bitmap: Object = BitMap.new()
		# Fill it from the image alpha
		bitmap.create_from_image_alpha(image)
		# Assign it to the mask
		texture_click_mask = bitmap

func on_mouse_entered() -> void:
	Global.mouse_in_water = true
	Global.show_tooltip.emit(Global.tooltip_type.FOOD)

func on_mouse_exited() -> void:
	Global.mouse_in_water = false
	Global.hide_tooltip.emit()

func on_pressed() -> void:
	Global.water_clicked.emit(get_global_mouse_position())
