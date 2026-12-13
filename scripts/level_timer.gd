extends RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "%.2f" % $"../Timer".time_left


func _on_timer_timeout() -> void:
	$"../scene_manager"._switch_scenes()
