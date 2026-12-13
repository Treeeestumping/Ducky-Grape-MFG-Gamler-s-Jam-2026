extends Button

@export var title_texture: TextureRect

@export var max_rotation: float = 15.0
var current_x: float = 0.0
@export var rotation_speed: float = 0.5

var current_y: float = 0.0

func _process(delta: float) -> void:
	var mouse_pos = get_local_mouse_position()

	var x = remap(mouse_pos.x, 0.0, size.x, -max_rotation, max_rotation)
	var y = remap(mouse_pos.y * -1, 0.0, size.y, -max_rotation, max_rotation)

	# Clamp rotation
	x = clampf(x, -max_rotation, max_rotation)
	y = clampf(y, -max_rotation, max_rotation)

	# Interpolate rotation
	current_x = lerpf(current_x, y, delta * rotation_speed)
	current_y = lerpf(current_y, x, delta * rotation_speed)

	# Update shader
	title_texture.material.set_shader_parameter("x_rot", current_x)
	title_texture.material.set_shader_parameter("y_rot", current_y)
	
