extends Control
var timescale = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Settings.visible = false
	visible = false
	add_to_group("load_listeners")
	
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if $Settings.visible:
			$Settings.visible = false
			$Panel2.visible = !$Panel2.visible
			$VBoxContainer.visible = !$VBoxContainer.visible
		elif $VBoxContainer.visible and $Panel2.visible and !$"../deddd".visible:
			toggle_pause()
	if true:
		print(Engine.time_scale)
	#if Input.is_action_just_pressed("restart"):
	#	reset_stage()

	

func toggle_pause():
	if !get_tree().paused:
		timescale = Engine.time_scale
		Engine.time_scale = 1
	else:
		Engine.time_scale = timescale
	
	get_tree().paused = !get_tree().paused
	visible = get_tree().paused

func reset_stage():
	get_tree().paused = false
	Engine.time_scale = 1
	SceneLoader.load_scene(ResourceUID.id_to_text(ResourceLoader.get_resource_uid(get_tree().current_scene.scene_file_path)))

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
	reset_stage()

func _on_load_event(event: String):
	get_tree().paused = false
