extends RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = str($"../CanvasLayer2/Button".score)
	if $"../CanvasLayer2/Button".score >= 10:
		$"../Timer".paused = true
		$"../CanvasLayer2/Button".can_spawn_plate = false
