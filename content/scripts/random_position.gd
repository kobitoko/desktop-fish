extends Timer

@export var image_mask: Image

var target_position: Vector2 = Vector2(0, 0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timeout.connect(on_timeout)

func on_timeout() -> void:
	pass
	#target_position = Vector2(randf_range(-100, 140), randf_range(-100, 200))
	#target_position = Vector2(0,0)
	
