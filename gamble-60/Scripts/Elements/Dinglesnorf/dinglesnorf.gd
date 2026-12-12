extends RigidBody2D

@export var show_velocity: bool
@export var ball_scale: float

var angle_velocity = self.angular_velocity
var velocity = self.linear_velocity

const launchy = 100
func _ready() -> void:
	$CollisionShape2D.scale *= ball_scale
	$Sprite2D.scale *= ball_scale

func _physics_process(_delta: float) -> void:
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
