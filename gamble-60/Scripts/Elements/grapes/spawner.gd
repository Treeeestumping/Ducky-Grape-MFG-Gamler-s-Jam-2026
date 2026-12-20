extends Control

const THE_grape := preload("res://Scene/Elements/enemy.tscn")
const THE_lemon := preload("res://Scene/Elements/bumper.tscn")
const THE_splosion := preload("res://Scene/Elements/EXPLODEWOAH.tscn")
const i_love_coding = 0.625 #grape scale base thing um yea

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
var placing_lemon = false
#var ticker_rot = 135

func _ready() -> void:
	var lemon := $"../TextureButton"
	lemon.button_down.connect(func(): Input.action_press("place_lemon"))
	lemon.button_up.connect(func(): Input.action_release("place_lemon"))
	needle = $"../Speedmeter/needle"
	needle.rotation = deg_to_rad(ticker_rot)
	Megaload.wave = 0
	Megaload.damage = 10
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
	grape.health = floor(1 + Megaload.wave / 3) #SHOULD BE 1 OK 
	add_child(grape)
	alive_grapes.append(grape)
	$SFX/NewWaveSFX.play()
	$"../Camera".add_trama(0.05) # shakes camera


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
			$"../Camera".add_trama(0.45) # shakes camera
	if position.y < moved * step_size:
		position.y += 800 * delta
	elif position.y > moved * step_size:
		position.y = moved * step_size
	if count <= 11:
		needle.rotation = lerp_angle(needle.rotation, deg_to_rad(-120 + count * (255 / 11)), 30 * delta)
	if ( Input.is_action_pressed("place_lemon") ) and ( Megaload.damage >= 10 ):
		#THE_lemon.instantiate()
		placing_lemon = true
		$"../Selecting".visible = true
		Engine.time_scale = 0.1
		if Input.is_action_just_pressed("click") and !Input.is_action_just_pressed("place_lemon"):
			var lemon = THE_lemon.instantiate()
			lemon.position = get_global_mouse_position()
			add_sibling(lemon)
			Megaload.damage -= 10
	if placing_lemon:
		$"../Selecting/Sprite2D".visible = true
		$"../Selecting/Sprite2D".position = get_global_mouse_position()
	else:
		Engine.time_scale = 1
		$"../Selecting".visible = false
		if "visible" in $"../Selecting/Sprite2D":
			$"../Selecting/Sprite2D".visible = false
		$"../TextureButton/TextEdit".visible = false
	if Megaload.damage >= 10:
		$"../TextureButton/TextEdit".visible = true
	if !Input.is_action_just_pressed("place_lemon"):
		placing_lemon = false
	for child in alive_grapes:
		if child is CharacterBody2D:
			if child.global_position.y >= 530:
				kill()
	#print(global_position.y)
	#if (global_position).y >= 300:
	#	kill()



func _on_dinglesnorf_body_entered(body: Node) -> void:
	if "health" in body:
		
		Megaload.damage += 1
		if body.is_in_group("grape"):
			var sfx = randi_range(0, $GrapeSFX.get_child_count()-1) # Sorry for this lmao
			$GrapeSFX.get_child(sfx).play()
		
		if not body.is_queued_for_deletion(): #hits grape
			body.health -= 1
			
			var tween = create_tween()
			tween.tween_property(body.get_child(1),"scale",Vector2(i_love_coding*0.8,i_love_coding*1.2),0.05)
			tween.tween_property(body.get_child(1),"scale",Vector2(i_love_coding*1.2,i_love_coding*0.8),0.05)
			tween.tween_property(body.get_child(1),"scale",Vector2(i_love_coding*1,i_love_coding*1),0.05)
			
			if body.health <= 0:
				if body.is_in_group("grape"):
					var sfx = randi_range(0, $GrapeDeathSFX.get_child_count()-1) # Sorry for this lmao
					$GrapeDeathSFX.get_child(sfx).play()
				var splosion = THE_splosion.instantiate()
				splosion.position = body.global_position
				add_sibling(splosion)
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
