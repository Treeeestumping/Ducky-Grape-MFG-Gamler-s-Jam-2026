extends Node2D

@export var level_music: AudioStream

func _ready() -> void:
	if level_music:
		MusicPlayer.play_music(level_music)

func _on_play_pressed() -> void:
	SceneLoader.load_scene("uid://cw2q470d7ybpw")

func _on_settings_pressed() -> void:
	$Settings.show()

func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_exit_2_pressed() -> void:
	SceneLoader.load_scene("uid://dmhj6hed75rae")


func _on_how_2_quack_pressed() -> void:
	$AudioStreamPlayer.play()


func _on_button_BIG_DINGLE_pressed() -> void:
	$phatquack.play()
