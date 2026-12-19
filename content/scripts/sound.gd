extends AudioStreamPlayer2D

@export var sounds: Array[AudioStream]
@export var linear_volume: float = 1.0

func play_sound() -> void:
	if sounds.is_empty():
		return

	sounds.shuffle()
	stream = sounds[0]
	pitch_scale = randf_range(1.1, 1.3)
	volume_linear = linear_volume
	play()
