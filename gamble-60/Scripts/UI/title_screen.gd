extends Node2D

func _on_play_pressed() -> void:
	SceneLoader.load_scene("uid://dphhn2gyihk7l")

func _on_settings_pressed() -> void:
	$Settings.show()

func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_exit_2_pressed() -> void:
	SceneLoader.load_scene("uid://dmhj6hed75rae")
