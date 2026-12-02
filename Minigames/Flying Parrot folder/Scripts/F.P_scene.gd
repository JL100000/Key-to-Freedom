extends Node2D
@onready var win_screen_1: CanvasLayer = $WinScreen_1
@onready var win_screen_2: CanvasLayer = $WinScreen_2
@onready var win_screen: CanvasLayer = $WinScreen
@onready var tubes: PackedScene = preload("res://Minigames/Flying Parrot folder/Prefabs/F.P_tubes.tscn")
@onready var music: AudioStreamPlayer = $music
@onready var start_delay = $start_delay
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	TokenManager.FP_score = 0
	music.play()
	start_delay.start()
	await start_delay.timeout
	TokenManager.active = true
	#This creates a delay for the start so you are prepared and gets the score ready.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CanvasLayer/Control/Label.text = "SCORE: " + str(TokenManager.FP_score)
	if TokenManager.FP_score == 3000:
		if TokenManager.flying_parrot_won == true:
			TokenManager.active = false
			get_tree().paused = true
			if win_screen_1:
				win_screen_1.show()
		if TokenManager.flying_parrot_won == false:
			TokenManager.active = false
			get_tree().paused = true
			TokenManager.add_tokens(1)
			TokenManager.flying_parrot_won = true
			if win_screen:
				win_screen.show()
#Handles win and lose.

func _on_timer_timeout() -> void:
	var tubesInstance = tubes.instantiate()
	tubesInstance.position.x = 1280
	tubesInstance.position.y = randi_range(-250,30)
	add_child(tubesInstance)
	$Timer.start()
	#This helps with the random spawning of the tubes.


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://General/Scenes/arcade.tscn")
	#Just the back button that takes you back to the main arcade.
