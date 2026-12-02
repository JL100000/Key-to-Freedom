extends Node2D
@onready var music: AudioStreamPlayer = $music
#The main menu which has the button to play and go to the tutorials and the music.
func _ready() -> void:
	music.play()
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://General/Scenes/arcade.tscn")

func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("res://General/Scenes/tutorial.tscn")
