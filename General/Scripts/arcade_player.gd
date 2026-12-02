extends CharacterBody2D
class_name arcade_player
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@export var SPEED: float = 250.0
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var footsteps: AudioStreamPlayer = $footsteps

func _ready() -> void:
	audio_stream_player.play()
func _physics_process(delta: float) -> void:
	pass

	velocity = Vector2.ZERO
	
	
	if Input.is_action_pressed("up"):
		velocity.y = -SPEED
	if Input.is_action_pressed("down"):
		velocity.y = SPEED
	if Input.is_action_pressed("right"):
		velocity.x = SPEED
		animation.play("move")
		animation.flip_h = false
	if Input.is_action_pressed("left"):
		animation.play("move")
		velocity.x = -SPEED
		animation.flip_h = true
		
	
	move_and_slide()

	
	if velocity.length() == 0:
		animation.play("default")
		footsteps.stop()
		#When an x or y value is not being moved then the animation and sounds are defualt
	else:
		animation.play("move")
		if not footsteps.playing:
			footsteps.play()
			#Otherwise the player is moving and the moving animation can play and if the footsteps were not playing they now play
	
