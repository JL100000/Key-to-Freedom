extends Area2D
@onready var animation: AnimatedSprite2D = $Sprite2D
@onready var label: Label = $Label
var is_player_inside: bool = false
@onready var label_2: Label = $Label2
@onready var interact_sound: AudioStreamPlayer = $interact_sound



func _ready() -> void:
	label.visible = false
	label_2.visible = false
func _process(delta: float) -> void:
	if is_player_inside == true and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://Minigames/Planet Raiders folder/Scenes/P.R_scene.tscn")
#When you enter the arcade machine and click enter it takes you to the game.

func _on_body_entered(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = true
		animation.play("interact")
		label.visible = true
		label_2.visible = true
		interact_sound.play()
#When the body in entered the varaible is true and the sound + animation is played
func _on_body_exited(body: Node2D) -> void:
	is_player_inside = false
	animation.play("idle")
	label.visible = false
	label_2.visible = false
	#When the player exits the variable is false and the idle animation is played
