extends Node2D

@onready var player : Area2D = $Player
@onready var hud : CanvasLayer = $HUD

@export var mob_scene : PackedScene
@export var mob_spawn_timer : Timer
@export var mob_spawn : PathFollow2D
@export var score_timer : Timer
@export var start_timer : Timer
@export var start_pos : Marker2D

var score : int

const DEFAULT_SPAWN_TIME : float = 0.5

func _ready() -> void:
	player.hit.connect(OnHit)
	mob_spawn_timer.timeout.connect(_on_mob_timer_timeout)
	score_timer.timeout.connect(_on_score_timer_timeout)
	start_timer.timeout.connect(_on_start_timer_timeout)
	hud.start_game.connect(new_game)

func OnHit():
	game_over()

func game_over():
	$BGMusic.stop()
	$DeathSound.play()

	hud.show_game_over()
	mob_spawn_timer.stop()
	score_timer.stop()

func new_game():
	# reset values
	score = 0
	mob_spawn_timer.wait_time = DEFAULT_SPAWN_TIME

	# remove mobs
	get_tree().call_group("mobs", "queue_free")

	# Play BG Music
	if not $BGMusic.is_playing():
		$BGMusic.play()

	hud.update_score(score)
	hud.score_label.show()
	hud.show_message("Get Ready")
	player.dead = false
	player.start(start_pos.position)
	start_timer.start()

# Spawn the mobs
func spawn_mob():
	var mob = mob_scene.instantiate()
	mob_spawn.progress_ratio = randf()
	mob.position = mob_spawn.position
	
	var direction = mob_spawn.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	add_child(mob)

# Adds increasing difficulty capped at 40 seconds
func speed_up_mobs():
	mob_spawn_timer.wait_time -= 0.1
	

func _on_mob_timer_timeout():
	spawn_mob()

func _on_score_timer_timeout():
	score += 1
	hud.update_score(score)
	if score == 20:
		speed_up_mobs()
	elif score == 40:
		speed_up_mobs()

func _on_start_timer_timeout():
	mob_spawn_timer.start()
	score_timer.start()
