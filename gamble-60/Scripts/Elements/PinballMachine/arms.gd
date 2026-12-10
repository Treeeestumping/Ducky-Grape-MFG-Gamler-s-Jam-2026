extends Node2D

@onready var animation: AnimationPlayer = $Animation

var inputs = {
	"left_arm": 1,
	"right_arm": 2,
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _unhandled_input(event: InputEvent) -> void:
	for i in inputs.keys():
		if event.is_action_pressed(i):
			move(i)
	if event.is_action_pressed("left_arm"):
		$Animation.play("left_arm_up")
		$SFX/Activate.play()
	if event.is_action_pressed("right_arm"):
		$Animation.play("right_arm_up")
		$SFX/Activate.play()
		pass

func move(i):
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
