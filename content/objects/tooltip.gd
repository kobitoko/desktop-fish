extends Sprite2D

@export var tooltips: Dictionary[Global.tooltip_type, CompressedTexture2D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.show_tooltip.connect(set_tooltip_image)
	Global.hide_tooltip.connect(remove_tooltip_image)

# Called when the node enters the scene tree for the first time.
func _physics_process(_delta: float) -> void:
	var image_position: Vector2 = get_global_mouse_position() + Vector2(20, -20)
	global_position = lerp(global_position, image_position, 0.5)

func set_tooltip_image(type: Global.tooltip_type):
	texture = tooltips[type]

func remove_tooltip_image():
	texture = null
