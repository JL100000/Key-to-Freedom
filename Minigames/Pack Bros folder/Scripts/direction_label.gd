extends RichTextLabel
@onready var animation_player: AnimationPlayer = $AnimationPlayer
func show_text():
	animation_player.play("fade_in")
#Just the animation for the Pakbro instructions telling you what to do. This just intitiates the animation player fade in anaimtion.

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_text()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
