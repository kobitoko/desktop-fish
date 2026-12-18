extends AudioStreamPlayer2D

@export var sounds: Array[AudioStream]

func play_sound() -> void:
	if sounds.is_empty():
		return

	sounds.shuffle()
	stream = sounds[0]
	pitch_scale = randf_range(1.1, 1.3)
	play()
