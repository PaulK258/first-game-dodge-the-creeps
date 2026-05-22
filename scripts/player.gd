extends Area2D

signal hit

@export var animated_sprite : AnimatedSprite2D

var screen_size
var dead = false

const SPEED : int = 300

func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()
	body_entered.connect(OnBodyEntered)

func _physics_process(delta: float) -> void:
	if !dead:
		move(delta)

func move(delta):
	var velocity = Vector2.ZERO
	var x_direction : float = Input.get_axis("left", "right")
	var y_direction : float = Input.get_axis("up", "down")

	if x_direction or y_direction:
		if x_direction > 0: 
			velocity.x = x_direction * SPEED
		if x_direction < 0:
			velocity.x = x_direction * SPEED
		if y_direction > 0:
			velocity.y = y_direction * SPEED
		if y_direction < 0:
			velocity.y = y_direction * SPEED
	
	if velocity.x != 0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = velocity.x < 0
	elif velocity.y != 0:
		animated_sprite.play("up")
		animated_sprite.flip_v = velocity.y > 0
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		animated_sprite.play()
	else:
		animated_sprite.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

func OnBodyEntered(body):
	hide()
	dead = true
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)


func start(pos):
	position = pos
	animated_sprite.flip_h = false
	animated_sprite.flip_v = false
	show()
	$CollisionShape2D.disabled = false
