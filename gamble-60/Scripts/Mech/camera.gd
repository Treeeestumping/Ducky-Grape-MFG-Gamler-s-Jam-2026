extends Camera2D

@export var decay: float = 0.8
@export var max_offset: Vector2 = Vector2(100, 75)
@export var max_roll: float = 0.1
@export var follow_node: Node2D #unused rn

var trama: float = 0.0
var trama_power: int = 2

func _ready() -> void:
	randomize()

func _process(delta: float) -> void:
	if follow_node:
		global_position = follow_node.global_position #Follows the position of the node assigned\
		
	if trama:
		trama = max(trama - decay * delta, 0)
		shake()

func shake() -> void:
	var amount = pow(trama, trama_power)
	rotation = max_roll * amount * randf_range(-1, 1)
	offset.x = max_offset.x * amount * randf_range(-1, 1)
	offset.y = max_offset.y * amount * randf_range(-1, 1)

func add_trama(amount: float) -> void:
	trama = min(trama + amount, 1.0)
