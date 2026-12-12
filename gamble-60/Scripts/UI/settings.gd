extends Control

func _process(delta: float) -> void:
	pass

func _on_back_pressed() -> void:
	var parent = get_parent()
	if parent.name == "Title_Screen":
		hide()
	if parent.name == "Pause_Menu":
		visible = false
		$"../VBoxContainer".visible = true
		$"../Panel2".visible = true
		


func _on_fullscreen_pressed() -> void:
	var mode = DisplayServer.window_get_mode()
	if mode == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif mode == 3:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		get_tree().quit()
	
	
