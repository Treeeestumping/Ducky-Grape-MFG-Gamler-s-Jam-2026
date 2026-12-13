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
	
@export var hover_scale: Vector2 = Vector2(1.1, 1.1)
@export var hover_anim_length: float = 0.1
@export var _un_hover_anim_length: float = 0.1

@export var press_scale: Vector2 = Vector2(0.95, 0.95)
@export var press_animation_length_1: float = 0.1
@export var press_animation_length_2: float = 0.1

var animation_tween: Tween

func _ready() -> void:
	pressed.connect(_button_press)
	
	mouse_entered.connect(_button_hover)
	mouse_exited.connect(_button_unhover)
	
	pivot_offset_ratio = Vector2.ONE / 2.0

func _button_press() -> void:
	if animation_tween:
		animation_tween.kill()
	animation_tween = create_tween().set_trans(Tween.TRANS_SINE)
	animation_tween.tween_property(self, "scale", press_scale, press_animation_length_1)
	animation_tween.chain().tween_property(self, "scale", hover_scale, press_animation_length_2)

func _button_hover() -> void:
	if animation_tween:
		animation_tween.kill()
	animation_tween = create_tween().set_trans(Tween.TRANS_SINE)
	animation_tween.tween_property(self, "scale", hover_scale, hover_anim_length)
	
func _button_unhover() -> void:
	if animation_tween:
		animation_tween.kill()
	animation_tween = create_tween().set_trans(Tween.TRANS_SINE)
	animation_tween.tween_property(self, "scale", Vector2.ONE, _un_hover_anim_length)
