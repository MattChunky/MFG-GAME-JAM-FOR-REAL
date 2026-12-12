extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = randf_range(0, 360)
	scale = Vector2(randf_range(3, 12), randf_range(3, 12))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_finished() -> void:
	queue_free()
