extends Area2D
class_name enemy
@export var speed = 3
@onready var enemy_explosion = preload("res://Minigames/Planet Raiders folder/Prefabs/enemy_explosion.tscn")
@onready var laser_prefab = preload("res://Minigames/Planet Raiders folder/Prefabs/P.R_enemy_laser.tscn")
@onready var shoot_sound: AudioStreamPlayer = $shoot_sound
signal enemy_killed


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
#Just ignore this
func _process(delta):
	position.x -= speed
#This determines its horizontal speed to the right of the screen


func _on_area_entered(area: Area2D) -> void:
	if area is laser:
		var explosion = enemy_explosion.instantiate()
		explosion.position = position
		get_parent().add_child(explosion)
		queue_free()
		area.queue_free()
		enemy_killed.emit()
#If a player laser hits the enemy it will signal an explosiona nd add to the points through the signal


func _on_enemy_laser_timeout() -> void:
	if TokenManager.enemies_shooting == true:
		var laser_1 = laser_prefab.instantiate()
		shoot_sound.play()
		laser_1.position = position
		get_parent().add_child(laser_1)
		laser_1.add_to_group("missiles")
#This just determins how often the laser shoots and its position
