extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Settings.visible = false
	visible = false
	get_tree().paused = false
	
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if $Settings.visible:
			$Settings.visible = false
			$Panel2.visible = !$Panel2.visible
			$VBoxContainer.visible = !$VBoxContainer.visible
		elif $VBoxContainer.visible and $Panel2.visible:
			toggle_pause()
	

func toggle_pause():
	get_tree().paused = !get_tree().paused
	visible = get_tree().paused

func _on_resume_pressed() -> void:
	get_tree().paused = false
	visible = false


func _on_settings_2_pressed() -> void:
	$Settings.visible = true
	$VBoxContainer.visible = false
	$Panel2.visible = false


func _on_exit_to_title_pressed() -> void:
	get_tree().paused = false
	SceneLoader.load_scene("uid://b0mx0mx5ksayp")
	


func _on_restart_pressed() -> void:
	get_tree().paused = false
	SceneLoader.load_scene("uid://dphhn2gyihk7l")
