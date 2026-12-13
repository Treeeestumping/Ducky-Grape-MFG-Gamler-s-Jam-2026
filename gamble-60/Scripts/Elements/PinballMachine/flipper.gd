extends Node2D

var left_rotation = 0
var right_rotation = 0
var rotation_offset = 30


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if Input.is_action_pressed("left_arm") and !Megaload.draggable:
		if left_rotation > -47.5 + rotation_offset:
			left_rotation -= 750 * delta
		elif left_rotation <= -47.5 + rotation_offset:
			left_rotation = -47.5 + rotation_offset
	else:
		if left_rotation < 0 + rotation_offset:
			left_rotation += 750 * delta
		if left_rotation >= 0 + rotation_offset:
			left_rotation = 0 + rotation_offset
	
	if Input.is_action_pressed("right_arm") and !Megaload.draggable:
		if right_rotation < 47.5 - rotation_offset:
			right_rotation += 750 * delta
		elif right_rotation >= 47.5 - rotation_offset:
			right_rotation = 47.5 - rotation_offset
	else:
		if right_rotation > 0 - rotation_offset:
			right_rotation -= 750 * delta
		if right_rotation <= 0 - rotation_offset:
			right_rotation = 0 - rotation_offset
			
	if (Input.is_action_just_pressed("left_arm") or Input.is_action_just_pressed("right_arm")) and !Megaload.draggable:
		$SFX/Activate.play()
			
	$flipper.rotation_degrees = left_rotation
	$flipper2.rotation_degrees = right_rotation
