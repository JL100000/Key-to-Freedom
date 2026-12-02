extends Area2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var label: Label = $Label
var is_player_inside: bool = false
@onready var label_2: Label = $Label2
@onready var interact_sound: AudioStreamPlayer = $interact_sound
@onready var enter_sound: AudioStreamPlayer = $enter_sound


func _ready() -> void:
	label.visible = false
	label_2.visible = false





func _process(delta: float) -> void:
	if is_player_inside == true and Input.is_action_just_pressed("interact"):
		enter_sound.play()
		get_tree().change_scene_to_file("res://Minigames/Slime Quest/Scenes/S.Q_scene.tscn")
		#The two lines below ensure that previous checkpoints from other affected games are not carried into this one
		Gamedate.has_checkpoint = false
		Gamedate.checkpoint = Vector2.ZERO
#If player is inside and presses E takes them to the game. Also resets the checkpoints when entering for the first time




	


func _on_body_entered(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = true
		animation.play("interact")
		label.visible = true
		label_2.visible = true
		TokenManager.in_slime_quest = true
		interact_sound.play()
	#if area_entered and TokenManager.in_packbro:
		#is_player_inside = false
		#animation.play("idle")
		#label.visible = false
		#label_2.visible = false
#Ignore the code not needed but preserved just in case

func _on_body_exited(body: Node2D) -> void:
	is_player_inside = false
	animation.play("idle")
	label.visible = false
	label_2.visible = false
	TokenManager.in_slime_quest = false
#Makes the variable false and does not allow random entering
