extends CharacterBody2D

@export var health = 1.0

var variants = ["purple", "green"]
var current_variant

func _ready() -> void:
#	current_variant = variants.pick_random()
	current_variant = "purple"
	$Sprite2D.play(current_variant)
	$Sprite2D.speed_scale =  randf_range(1, 1.6)
	
	
#func _process(delta: float) -> void:
#	$Label.text = str(global_position.y) + "\n" + str(position.y)
	#position = Vector2(0,0)
	#global_position = get_global_mouse_position()
