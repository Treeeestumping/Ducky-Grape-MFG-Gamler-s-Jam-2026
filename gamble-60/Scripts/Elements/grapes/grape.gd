extends CharacterBody2D

@export var health = 1.0

func _ready() -> void:
	$Sprite2D/AnimationPlayer.play("grape_idle")
	
