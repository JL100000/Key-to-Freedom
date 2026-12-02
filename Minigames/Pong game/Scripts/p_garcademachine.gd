extends Area2D
@onready var label: Label = $Label
var is_player_inside: bool = false
@onready var label_2: Label = $Label2
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var interact_sound: AudioStreamPlayer = $interact_sound



func _ready() -> void:
	label.visible = false
	label_2.visible = false
func _process(delta: float) -> void:
	if is_player_inside == true and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://Minigames/Pong game/Scenes/pong_game.tscn")
#If player is inside and presses E takes them to the game



func _on_body_entered(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = true
		animation.play("interact")
		label.visible = true
		label_2.visible = true
		interact_sound.play()
#Makes the varible true allowing them to enter

func _on_body_exited(body: Node2D) -> void:
	is_player_inside = false
	animation.play("default")
	label.visible = false
	label_2.visible = false
#Makes the varible false not allowing them to randomly enter when playing another game
