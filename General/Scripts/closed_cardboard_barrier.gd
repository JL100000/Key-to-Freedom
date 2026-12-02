extends StaticBody2D
var is_player_inside: bool = false
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var collect_sound: AudioStreamPlayer = $collect_sound





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if global_position in Boxtracker.destroyed_boxes:
		queue_free()
	#If the global position has been added below to the boxtracker list then it destroys itself and does not respawn even when the scene reloads

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_player_inside == true and Input.is_action_just_pressed("interact"):
		Boxtracker.destroyed_boxes.append(global_position)
		#This function here adds the boxes global position to the list and if it is on there next time the arcade respawns it will be ignored
		queue_free()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = true
		animation.play("interact")
		collect_sound.play()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is arcade_player:
		is_player_inside = false
		animation.play("default")
		
