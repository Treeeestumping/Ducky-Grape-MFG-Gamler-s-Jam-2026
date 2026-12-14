extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


func _on_button_pressed() -> void:
	get_tree().paused = false
	SceneLoader.load_scene("uid://cw2q470d7ybpw")

func _process(delta: float) -> void:
	if visible and Input.is_action_just_pressed("ui_cancel"):
		SceneLoader.load_scene("uid://cw2q470d7ybpw")


func _on_exit_to_title_pressed() -> void:
	get_tree().paused = false
	SceneLoader.load_scene("uid://b0mx0mx5ksayp")
