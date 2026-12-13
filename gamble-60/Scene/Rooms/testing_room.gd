extends Node2D

@export var level_music: AudioStream



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if level_music:
		MusicPlayer.play_music(level_music)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
