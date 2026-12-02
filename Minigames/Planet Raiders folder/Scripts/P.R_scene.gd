extends Node2D
@onready var enemy_prefab = preload("res://Minigames/Planet Raiders folder/Prefabs/P.R_enemy.tscn")
@onready var explosion_prefab = preload("res://Minigames/Planet Raiders folder/Prefabs/P.R_explosion.tscn")
# Called when the node enters the scene tree for the first time.
var score = 0
@onready var death_screen: CanvasLayer = $DeathScreen
@onready var win_screen_1: CanvasLayer = $WinScreen_1
@onready var win_screen_2: CanvasLayer = $WinScreen_2
@onready var game_ui: Control = $game_ui
@onready var score_label: Label = $game_ui/score_label
@onready var music: AudioStreamPlayer = $music



func _ready():
	_update_ui()
	TokenManager.enemies_spawning = true
	TokenManager.enemies_shooting = true
	music.play()
#Begines by starting spawning, playing soundtrack, and constantly updating the score.
func _update_ui():
	$game_ui/score_label.text = "Score: " + str(score)
	if score == 2000:
		if TokenManager.planet_raiders_won == true:
			get_tree().call_group("missiles", "queue_free")
			get_tree().paused = true
			if win_screen_1:
				win_screen_1.show()
		elif TokenManager.planet_raiders_won == false:
			get_tree().call_group("missiles", "queue_free")
			get_tree().paused = true
			TokenManager.add_tokens(1)
			TokenManager.planet_raiders_won = true
			if win_screen_2:
				win_screen_2.show()
		for enemy in get_tree().get_nodes_in_group("enemies"):
			var explosion = explosion_prefab.instantiate()
			explosion.position = enemy.position
			get_parent().add_child(explosion)
			enemy.queue_free()
			#Tjis large piece of code handles win, lose, scoring and a few enemy aspects.

func _on_enemy_killed():
	score += 50
	_update_ui()
#The enemy killed function gives you points while updating score

func _on_pr_enemy_spawn_timeout() -> void:
	if TokenManager.enemies_spawning == true:
		var enemy = enemy_prefab.instantiate()
		var random_y = randi_range(30,610)
		enemy.position = Vector2(1200,random_y)
		enemy.enemy_killed.connect(_on_enemy_killed)
		add_child(enemy)
		enemy.add_to_group("enemies")
		#enemy spawning and positioning


func _on_pr_player_player_killed() -> void:
	TokenManager.enemies_shooting = false
	TokenManager.enemies_spawning = false
	get_tree().call_group("missiles", "queue_free")
	if death_screen:
		death_screen.show()
#Deletes enemies and shows the death screen when you die.

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://General/Scenes/arcade.tscn")
