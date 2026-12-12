extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Settings.visible = false
	visible = false
	
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if $Settings.visible:
			$Settings.visible = false
			toggle_quick_settings()
		elif !$Settings.visible:
			toggle_pause()

func toggle_quick_settings():
	$Panel2.visible = !$Panel2.visible
	$VBoxContainer.visible = !$VBoxContainer.visible

func toggle_pause():
	get_tree().paused = !get_tree().paused
	visible = get_tree().paused

func _on_resume_pressed() -> void:
	get_tree().paused = false
	visible = false


func _on_settings_2_pressed() -> void:
	$Settings.visible = true
	toggle_quick_settings()
