extends Node

var mouse_in_water: bool = false

var food_group_name: StringName = "food"

@warning_ignore("unused_signal")
signal water_clicked(_global_position: Vector2)

@warning_ignore("unused_signal")
signal show_tooltip(type: tooltip_type)

@warning_ignore("unused_signal")
signal hide_tooltip()

enum tooltip_type {FOOD, MUTE, SOUND, MOVE_WIN, RESIZE_WIN, CLOSE}
