extends StaticBody2D

var health = 8
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Dinglesnorf":
		health -= 1
		if health <= 0:
			self.queue_free()
