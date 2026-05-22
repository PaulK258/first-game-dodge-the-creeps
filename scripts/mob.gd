extends RigidBody2D

@export var animated_sprite : AnimatedSprite2D

func _ready() -> void:
	$VisibleOnScreenEnabler2D.screen_exited.connect(OnScreenExited)
	
	var mob_types : Array = Array(animated_sprite.sprite_frames.get_animation_names())
	animated_sprite.animation = mob_types.pick_random()
	animated_sprite.play()

func OnScreenExited():
	queue_free()
