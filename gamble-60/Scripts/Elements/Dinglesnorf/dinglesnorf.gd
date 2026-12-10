extends RigidBody2D

@export var show_velocity: bool

var angle_velocity = self.angular_velocity
var velocity = self.linear_velocity

const launchy = 100

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if show_velocity == true:
		print("anglular: " + str(angle_velocity))
		print("linear" + str(velocity))
#	print(is_contact_monitor_enabled())

func _on_body_entered(body: Node) -> void:
#	print(body.name)

	if body.name == "Bumper":
		self.linear_velocity.y += -launchy
		$SFX/Bump.play()
		$SFX/Hit.play()
	
	if body.is_in_group("pin_ball_arm"):
		var angle = body.rotation * 180/PI
		self.linear_velocity.x += -launchy * cos(angle)
		self.linear_velocity.y += -launchy * sin(angle)
		$SFX/Hit.play()
		print(angle)
	
