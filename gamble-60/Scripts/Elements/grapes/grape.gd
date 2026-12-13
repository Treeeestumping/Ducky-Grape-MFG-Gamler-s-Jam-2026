extends CharacterBody2D

@export var health = 1.0

var variants = ["purple", "green"]

func _ready() -> void:
	$Sprite2D.play(variants.pick_random())
	$Sprite2D.speed_scale = randi_range(100, 160) * 0.01
	
