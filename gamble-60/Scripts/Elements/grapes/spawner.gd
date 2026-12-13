extends Control

const THE_grape := preload("res://Scene/Elements/enemy.tscn")

@export var enemies: int = 0
@export var board_width: float = 512.0
@export var start_y: float = 50.0
@export var row_spacing: float = 60.0
@export var enemy_width: float = 48.0
@export var interval: float = 4.0
@export var health: float = 1.0
@export var min_enemies: int = 3
@export var max_enemies: int = 18

var _elapsed: float = 0.0
var alive_grapes = []
var step_size = 64
var moved = 0
var count = 0
var ticker_rot = -120
var needle
#var ticker_rot = 135

func _ready() -> void:
	needle = $"../Speedmeter/needle"
	needle.rotation = deg_to_rad(ticker_rot)
	Megaload.wave = 0
	spawn_random_wave()

func spawn_wave(amount: int) -> void:
	var start_x := (get_viewport_rect().size.x - board_width) / 2.0
	var remaining := amount
	var row := 0
	var index := 0
	
	while remaining > 0:
		var capacity := 4 if row % 2 == 0 else 3
		var in_row := mini(remaining, capacity)
		var gap := (board_width - (in_row * enemy_width)) / float(in_row + 1)
		var y := start_y + (row * row_spacing)
		
		for col in range(in_row):
			var x := start_x + gap + (enemy_width / 2.0) + col * (enemy_width + gap)
			var spawn_pos := Vector2(x, y)
			print("Enemy: %d spawning at %s" % [index, spawn_pos])
			spawn(spawn_pos)
			index += 1
		remaining -= in_row
		row += 1

func spawn(pos: Vector2) -> void:
	var grape = THE_grape.instantiate()
	grape.position = pos
	grape.health = floor(1 + Megaload.wave / 3)
	add_child(grape)
	alive_grapes.append(grape)


func _process(delta: float) -> void:
	_elapsed += delta
	if _elapsed >= interval:
		_elapsed -= interval
		if count <= 11:
			count += 1
			$"../Speedmeter/tick".play()
		if count == 11:
			moved += 1
			count = 0
			$"../Speedmeter/tock".play()
	if position.y < moved * step_size:
		position.y += 800 * delta
	elif position.y > moved * step_size:
		position.y = moved * step_size
	if count <= 11:
		needle.rotation = lerp_angle(needle.rotation, deg_to_rad(-120 + count * (255 / 11)), 30 * delta)
	if position.y >= 290:
		kill()



func _on_dinglesnorf_body_entered(body: Node) -> void:
	if "health" in body and not body.is_queued_for_deletion():
		body.health -= 1
		if body.health <= 0:
			alive_grapes.erase(body)
			body.queue_free()
			if alive_grapes.is_empty():
				Megaload.wave += 1
				spawn_random_wave.call_deferred()

func spawn_random_wave() -> void:
	moved = 0
	position.y = 0.0
	count = 0
	_elapsed = 0.0
	var amount := randi_range(maxi(1, min_enemies), max_enemies)
	spawn_wave(amount)

func kill() -> void:
	get_tree().paused = true
	$"../deddd".visible = true
	var waves_s
	if Megaload.wave != 1:
		waves_s = "s"
	else:
		waves_s = ""	
	$"../deddd/RichTextLabel2".text = str(Megaload.wave) + "[wave rate=40.0 level=10 connected=1] wave" + waves_s + " cleared"
	$"../deddd/AudioStreamPlayer".play()
