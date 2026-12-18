extends Node2D

const FOOD = preload("uid://b3625e775ssny")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.water_clicked.connect(on_water_clicked)

func on_water_clicked(_global_position: Vector2):
	var new_food = FOOD.instantiate()
	new_food.global_position = _global_position
	add_child(new_food)
