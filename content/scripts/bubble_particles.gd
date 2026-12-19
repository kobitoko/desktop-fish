extends CPUParticles2D

@export var image: CompressedTexture2D

@onready var bubble_sound: AudioStreamPlayer2D = $bubble_sound
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if image:
		texture = image
	
	timer.timeout.connect(on_timeout)
	timer.wait_time = randf_range(1, 30)
	timer.start()

func on_timeout() -> void:
	timer.wait_time = randf_range(7, 40)
	bubble_sound.play_sound()
