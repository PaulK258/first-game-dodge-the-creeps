extends CanvasLayer

signal start_game

@export var message_label : Label
@export var score_label : Label
@export var start_btn : Button
@export var quit_btn : Button
@export var restart_btn : Button

func _ready() -> void:
	start_btn.pressed.connect(_on_start_game)
	restart_btn.pressed.connect(_on_restart_btn)
	quit_btn.pressed.connect(_on_quit_btn)
	$MessageTimer.timeout.connect(_on_message_timeout)

	message_label.text = "Dodge the Creeps!"
	message_label.show()
	

func show_message(text):
	message_label.text = text
	message_label.show()
	$MessageTimer.start()

func update_score(score):
	score_label.text = str(score)

# Messages
func show_game_over():
	show_message("GAME OVER")
	await $MessageTimer.timeout

	message_label.text = "Dodge the Creeps!"
	message_label.show()

	await get_tree().create_timer(1.0).timeout
	restart_btn.show()
	quit_btn.show()

func _on_message_timeout():
	message_label.hide()

func _on_start_game():
	start_btn.hide()
	quit_btn.hide()
	start_game.emit()

func _on_restart_btn():
	restart_btn.hide()
	quit_btn.hide()
	start_game.emit()

func _on_quit_btn():
	get_tree().quit()
