extends RigidBody2D

@export var show_velocity: bool

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	if show_velocity == true:
		print(linear_velocity)
	pass
