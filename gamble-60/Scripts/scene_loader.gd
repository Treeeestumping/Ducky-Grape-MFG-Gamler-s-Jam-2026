extends Node

signal progress_changed(progress)
signal load_finished

var loading_screen: PackedScene = preload("uid://b078gd43jekxo")
var loaded_resources: PackedScene
var scene_path: String
var progress: Array = []
var use_sub_threads: bool = true
var is_loading: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	set_process(false)
	
func load_scene(_scene_path: String) -> void:
	if is_loading:
		return
	is_loading = true
	Engine.time_scale = 1
	scene_path = _scene_path
	
	var new_load_screen = loading_screen.instantiate()
	add_child(new_load_screen)
	progress_changed.connect(new_load_screen._on_progress_changed)
	load_finished.connect(new_load_screen._on_load_finished)
	
	await new_load_screen.loading_screen_ready
	
	start_load()
	
func start_load() -> void:
	var state = ResourceLoader.load_threaded_request(scene_path, "", use_sub_threads)
	if state == OK:
		set_process(true)

func _process(_delta: float) -> void:
	
	var load_status = ResourceLoader.load_threaded_get_status(scene_path, progress)
	if not progress.is_empty():
		progress_changed.emit(progress[0])
	match load_status:
		ResourceLoader.THREAD_LOAD_INVALID_RESOURCE, ResourceLoader.THREAD_LOAD_FAILED:
			set_process(false)
			is_loading = false
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			loaded_resources = ResourceLoader.load_threaded_get(scene_path)
			get_tree().paused = true
			get_tree().change_scene_to_packed(loaded_resources)
			is_loading = false
			load_finished.emit()
