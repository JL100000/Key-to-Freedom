extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if TokenManager.tokens == 6 and TokenManager.have_key == true:
		queue_free()
		#When the token manager has 6 tokens  and you have bought the key the key dissapears to give the illusion you have bought it.
