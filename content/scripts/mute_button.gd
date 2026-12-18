extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggled.connect(on_toggled)
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)

func on_toggled(is_toggled: bool) -> void:
	AudioServer.set_bus_mute(0, is_toggled)

func on_mouse_entered() -> void:
	var mute_icon: Global.tooltip_type = Global.tooltip_type.MUTE
	if AudioServer.is_bus_mute(0):
		mute_icon = Global.tooltip_type.SOUND
	Global.show_tooltip.emit(mute_icon)

func on_mouse_exited() -> void:
	Global.hide_tooltip.emit()
