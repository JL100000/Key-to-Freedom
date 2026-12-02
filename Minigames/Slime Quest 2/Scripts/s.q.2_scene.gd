extends Node2D
@onready var win_screen_1: CanvasLayer = $WinScreen_1
@onready var win_screen_2: CanvasLayer = $WinScreen_2
@onready var death_screen: CanvasLayer = $DeathScreen
@onready var explosion = preload("res://Minigames/Slime Quest/Prefabs/S.Q_explosion.tscn")
@onready var music: AudioStreamPlayer = $music


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Gamedate.has_checkpoint = false
	Gamedate.checkpoint = Vector2.ZERO
	music.play()
#resets checkpoint system

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://General/Scenes/arcade.tscn")
