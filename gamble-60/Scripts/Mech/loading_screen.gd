extends CanvasLayer

signal loading_screen_ready


@export var animation_player: AnimationPlayer

func _ready() -> void:
	await animation_player.animation_finished
	loading_screen_ready.emit()
	get_tree().paused = false # so if u pause when it happens u dont softlock yay
	
func _on_progress_changed(_new_value: float) -> void:
	pass
	
func _on_load_finished() -> void:
	animation_player.play_backwards()
	await animation_player.animation_finished
	get_tree().paused = false
	get_tree().call_group("load_listeners", "_on_load_event", "load_animation_finished")
	queue_free()
