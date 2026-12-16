extends RigidBody2D

@export var show_velocity: bool
@export var ball_scale: float

var angle_velocity = self.angular_velocity
var velocity = self.linear_velocity
var gravity = self.gravity_scale
var mouse_over_hitbox = false
var dragging = false
var strength
var i_love_coding
var pulse: float = 0
var start_scale
var pulse_scale: float = 0.05

const launchy = 100
func _ready() -> void:
	$CollisionShape2D.scale *= ball_scale
	start_scale = ball_scale * $Sprite2D.scale
	$Sprite2D.scale = start_scale
	$Area2D/CollisionShape2D.scale *= ball_scale
	$Polygon2D.visible = false
	self.gravity_scale = 0
	Megaload.draggable = true
	
	i_love_coding = $Sprite2D.transform.get_scale().x


	#process_mode = Node.PROCESS_MODE_INHERIT
	

func _physics_process(delta: float) -> void:
	
	if show_velocity == true:
		print("anglular: " + str(angle_velocity))
		print("linear" + str(velocity))
	if mouse_over_hitbox and Megaload.draggable:
		pulse_scale = lerp(pulse_scale, 0.1, 25 * delta)
		$Sprite2D.modulate = lerp($Sprite2D.modulate, Color(0.8, 0.8, 0.8, 0.95), 25 * delta)
	elif !mouse_over_hitbox and Megaload.draggable:
		pulse_scale = lerp(pulse_scale, 0.05, 25 * delta)
	if Input.is_action_just_pressed("click"):
		print(get_local_mouse_position())
	if Megaload.draggable:
		if Input.is_action_just_released("click"):
			if dragging:
				$Polygon2D.visible = false
				if !mouse_over_hitbox:
					Megaload.draggable = false
					self.linear_velocity = -get_local_mouse_position().normalized() * strength * 1000
					self.gravity_scale = gravity
					
		if Input.is_action_pressed("click"):
			$Sprite2D.modulate = lerp($Sprite2D.modulate, Color(0.7, 0.7, 0.7, 1.0), 25 * delta)
			if Input.is_action_just_pressed("click") and mouse_over_hitbox:
				print("draggingg")
				dragging = true
				$Polygon2D.visible = true
		elif !Input.is_action_pressed("click"):
			dragging = false
			$Sprite2D.modulate = lerp($Sprite2D.modulate, Color(1, 1, 1, 1.0), 25 * delta)
		$Polygon2D.rotation = -((get_viewport().get_mouse_position() - get_global_transform_with_canvas().origin) * Vector2(1, -1)).angle() - PI / 2
		var points: PackedVector2Array = $Polygon2D.polygon
		points[2] = $Polygon2D.get_local_mouse_position()
		$Polygon2D.polygon = points
		strength = (min(get_local_mouse_position().length() * 4, 1000) / 1000)
		$Polygon2D.color = Color(Color.from_hsv(0.3 - 0.3 * strength,0.5,1))
		pulse = wrapf(pulse + 0.5 * delta, 0.0, 1.0)
		var wave := sin(pulse * TAU)
		$Sprite2D.scale = start_scale + Vector2( ( wave + 1 ) * pulse_scale ,  ( wave + 1 ) * pulse_scale )
	if !Megaload.draggable:
		$Sprite2D.scale = lerp($Sprite2D.scale, start_scale, 30 * delta)
		$Sprite2D.modulate = lerp($Sprite2D.modulate, Color(1, 1, 1, 1), 25 * delta)
	$CPUParticles2D.color = Color(1,1,1,(linear_velocity.length()/5000) )





#	print(is_contact_monitor_enabled())


func _on_body_entered(body: Node) -> void:
#	print(body.name)
	var tween = create_tween()
	tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*0.8,i_love_coding*1.2),0.05)
	tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*1.2,i_love_coding*0.8),0.05)
	tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*1,i_love_coding*1),0.05)

	if body.is_in_group("lemon"):
#		self.linear_velocity.y += -launchy
		
		$SFX/Hit.play()
	$SFX/Bump.play()



func _on_area_2d_mouse_entered() -> void:
	mouse_over_hitbox = true


func _on_area_2d_mouse_exited() -> void:
	mouse_over_hitbox = false
