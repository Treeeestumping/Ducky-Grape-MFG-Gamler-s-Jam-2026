extends Control

enum Background {STARS, WATER, GREEN, GRASS}

@export var background: Background = Background.GRASS

func _ready() -> void:
	get_child(background).visible = true
