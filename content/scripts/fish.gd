extends CharacterBody2D

const LERP_WEIGHT: float = 0.015
const MOUTH_OFFSET: Vector2 = Vector2(50.0, 10.0)

@export var images: Array[CompressedTexture2D]

@onready var fish_area: Area2D = $fish_area
@onready var fish_sprite: Sprite2D = $fish_sprite
@onready var mouth_collision: CollisionShape2D = $fish_area/mouth_collision
@onready var sound_eat: AudioStreamPlayer2D = $sound_eat
@onready var random_position: Timer = $random_position
@onready var sound_grow: AudioStreamPlayer2D = $sound_grow

var last_position: Vector2 = Vector2(512.0, 512.0)
var food_counter: int = 0

func _ready() -> void:
	if not is_instance_valid(fish_area):
		return

	set_image(0)
	update_mouth_position()
	fish_area.body_entered.connect(on_body_entered)
	
	var tween_rotate: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween_rotate.tween_property(fish_sprite,"rotation_degrees", 3, 2)
	tween_rotate.tween_property(fish_sprite,"rotation_degrees", -3, 3)

	var tween_vertical: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween_vertical.tween_property(fish_sprite, "position:y", 6, 1)
	tween_vertical.tween_property(fish_sprite, "position:y", -6, 2)

func update_mouth_position() -> void:
	if not is_instance_valid(fish_sprite)\
			or not is_instance_valid(fish_area)\
			or not is_instance_valid(mouth_collision):
		return

	# Depending on image, set it to the edge of the fish mouth
	var image_half_width = fish_sprite.texture.get_width() * 0.5
	mouth_collision.position = Vector2(-image_half_width, 0) + MOUTH_OFFSET

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(fish_sprite) or not is_instance_valid(fish_area)\
			or not is_instance_valid(random_position):
		return

	if Global.mouse_in_water:
		last_position = get_global_mouse_position()
	elif not get_tree().get_nodes_in_group(Global.food_group_name).is_empty():
		var target: CharacterBody2D = get_tree().get_nodes_in_group(Global.food_group_name)[0]
		last_position = target.global_position
	#else:
		#last_position = global_position + random_position.target_position

	# flip the fish image when its going the other direction
	var flip_image: bool = global_position.x < last_position.x
	fish_sprite.flip_h = flip_image

	# flip the fish's mouth area according to the sprite's flip too
	var mouth_x_flip: float = -1 if flip_image else 1
	fish_area.scale = Vector2(mouth_x_flip, 1)

	# always update position so fish doesn't suddenly stop
	global_position = global_position.lerp(last_position, LERP_WEIGHT)

func on_body_entered(body: Node2D) -> void:
	if not body.is_in_group(Global.food_group_name):
		return

	food_counter += 1
	var has_grown: bool = false
	if food_counter == 10:
		set_image(1)
		has_grown = true
	elif food_counter == 20:
		set_image(2)
		has_grown = true

	body.queue_free()

	if not is_instance_valid(sound_eat):
		return
	sound_eat.play_sound()
	if not is_instance_valid(sound_grow) or not has_grown:
		return
	sound_grow.play_sound()

func set_image(_index: int) -> void:
	if not is_instance_valid(fish_sprite):
		return

	fish_sprite.texture = images[_index]
	update_mouth_position()
