extends Node2D

func _ready() -> void:
	$Sprite2D/AnimationPlayer.play("explode", -1, 0.4)
	$AudioStreamPlayer.play()
	await $Sprite2D/AnimationPlayer.animation_finished
	queue_free()
