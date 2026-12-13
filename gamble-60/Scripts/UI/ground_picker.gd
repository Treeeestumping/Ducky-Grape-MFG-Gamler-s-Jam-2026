extends Control

enum Background {GRASS, BROWN, STARS}

@export var background: Background = Background.GRASS

func _ready() -> void:
	get_child(background).visible = true
