extends CharacterBody2D

const WATER_GRAVITY_MODIFIER: float = 0.05

@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sound_drop: AudioStreamPlayer2D = $sound_drop
@onready var food_heart: Sprite2D = $food_heart

var tween_float: Tween

func _ready() -> void:
	if not is_instance_valid(timer) or not is_instance_valid(sound_drop) or not is_instance_valid(food_heart):
		return

	timer.timeout.connect(on_timeout)
	add_to_group(Global.food_group_name)
	sound_drop.play_sound()
	
	tween_float = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween_float.tween_property(food_heart, "position:x", 8, 1)
	tween_float.tween_property(food_heart, "position:x", -8, 2)

func on_timeout() -> void:
	if not is_instance_valid(collision_shape_2d):
		return
	collision_shape_2d.disabled = false

func _physics_process(_delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * WATER_GRAVITY_MODIFIER * _delta

	if is_equal_approx(velocity.y, 0):
		tween_float.pause()
	else:
		tween_float.play()
	move_and_slide()
