extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_actual_timer_timeout() -> void:
	if $peppers.get_child_count() < 1:
		Global.minigame_won = true
	else:
		Global.minigame_won = false
	$scene_manager._switch_scenes()
