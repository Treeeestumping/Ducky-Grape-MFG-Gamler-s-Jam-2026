extends AudioStreamPlayer

func play_music(new_stream: AudioStream) -> void:
	if stream == new_stream and playing:
		return
	stream = new_stream
	play()
