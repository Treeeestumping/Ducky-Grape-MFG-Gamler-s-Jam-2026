extends Control

var time = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$FPS.text = "FPS: " + str(Engine.get_frames_per_second())
	time += delta
	
	$Health.text = "Health: " + str(floor(1 + Megaload.wave / 3))
	$Wave.text = "Wave: " + str(Megaload.wave)
	$Hitsw.text = "Points: " + str(Megaload.damage * 10)
