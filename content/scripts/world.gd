extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_window().min_size = Vector2i(200, 200)

func _physics_process(_delta: float) -> void:
	# width and height is always same.
	get_window().size.x = get_window().size.y
