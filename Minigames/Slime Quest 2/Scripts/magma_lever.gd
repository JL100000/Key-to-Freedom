extends Area2D
signal  activated1
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var activated_sound: AudioStreamPlayer = $activated_sound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#When it's body is entered the signal emits deleting the magma blockage.
func _on_body_entered(body: Node2D) -> void:
	animation.play("activated")
	activated_sound.play()
	activated1.emit()
