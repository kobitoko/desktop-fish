extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_down.connect(on_button_down)
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)

func on_button_down() -> void:
	get_tree().quit()

func on_mouse_entered() -> void:
	Global.show_tooltip.emit(Global.tooltip_type.CLOSE)

func on_mouse_exited() -> void:
	Global.hide_tooltip.emit()
