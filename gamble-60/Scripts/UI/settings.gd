extends Control

var sfx_adjust: HSlider
var music_adjust: HSlider
var user_prefs: UserPreferences

func _ready() -> void:
	user_prefs = UserPreferences.load_or_create()
	
	sfx_adjust = get_node_or_null("%SFX_Adjust") as HSlider
	music_adjust = get_node_or_null("%Music_Adjust") as HSlider
	
	if sfx_adjust:
		sfx_adjust.value = user_prefs.sfx_audio_level
	if music_adjust:
		music_adjust.value = user_prefs.music_audio_level

func _process(_delta: float) -> void:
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
	
	


func _on_sfx_adjust_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), linear_to_db(value))
	if user_prefs:
		user_prefs.sfx_audio_level = value
		user_prefs.save()


func _on_music_adjust_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), linear_to_db(value))
	if user_prefs:
		user_prefs.music_audio_level = value
		user_prefs.save()


func _on_input_item_selected(index: int) -> void:
	Megaload.input_mode = index
