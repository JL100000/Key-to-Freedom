extends Area2D
signal player_killed
@onready var laser_prefab = preload("res://Minigames/Planet Raiders folder/Prefabs/P.R_player_missile.tscn")
@onready var explosion_prefab = preload("res://Minigames/Planet Raiders folder/Prefabs/enemy_explosion.tscn")
@onready var death_sound: AudioStreamPlayer = $death_sound
@onready var shoot_sound: AudioStreamPlayer = $shoot_sound
@onready var engine_noise: AudioStreamPlayer = $engine_noise




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	if Input.is_action_pressed("up") and position.y > 35:
		engine_noise.play()
		position.y -= 5
	if Input.is_action_pressed("down") and position.y < 615:
		engine_noise.play()
		position.y += 5
	if Input.is_action_pressed("right") and position.x < 900:
		engine_noise.play()
		position.x += 5
	if Input.is_action_pressed("left") and position.x > 30:
		engine_noise.play()
		position.x -= 5
		#The general movement speed mechanics. Nothing too special
	if Input.is_action_just_pressed("shoot"):
		shoot_sound.play()
		var laser = laser_prefab.instantiate()
		laser.position = position
		get_parent().add_child(laser)
		laser.add_to_group("missiles")
#This just creates a laser and shoots it for the player when the action is pressed

func _on_area_entered(area: Area2D) -> void:
	if area is enemy_laser:
		death_sound.play()
		var explosion = explosion_prefab.instantiate()
		explosion.position = position
		get_parent().add_child(explosion)
		queue_free()
		player_killed.emit()
#If an enemy hits the player it kills itself ending the game and creating an explosion.
