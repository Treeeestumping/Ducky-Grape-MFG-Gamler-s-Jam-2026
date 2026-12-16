extends StaticBody2D

const i_love_coding = 0.375
var health = 8
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Dinglesnorf":
		health -= 1
		
		var tween = create_tween()
		tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*0.8,i_love_coding*1.2),0.05)
		tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*1.2,i_love_coding*0.8),0.05)
		tween.tween_property($Sprite2D,"scale",Vector2(i_love_coding*1,i_love_coding*1),0.05)
		$CPUParticles2D.emitting = true
		
		if health <= 0:
			self.queue_free()
