extends Area2D
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var label: Label = $Label
var is_player_inside: bool = false
@onready var label_2: Label = $Label2
@onready var interact_sound: AudioStreamPlayer = $interact_sound


func _ready() -> void:
	label.visible = false
	label_2.visible = false
func _process(delta: float) -> void:
	if is_player_inside == true and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://Minigames/Pack Bros folder/Scenes/P.B_scene.tscn")
#Takes you the PacBro game



func _on_body_entered(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = true
		animation.play("interact")
		label.visible = true
		label_2.visible = true
		TokenManager.in_packbro = true
		interact_sound.play()
	#if area_entered and TokenManager.in_slime_quest:
		#is_player_inside = false
		#animation.play("idle")
		#label.visible = false
		#label_2.visible = false
#This code has no purpose and is jsut being kept nullified untill it is needed

func _on_body_exited(body: Node2D) -> void:
	is_player_inside = false
	animation.play("idle")
	label.visible = false
	label_2.visible = false
	TokenManager.in_packbro = false
	#Just plays the idle animation and make the variable false when body has exited.
