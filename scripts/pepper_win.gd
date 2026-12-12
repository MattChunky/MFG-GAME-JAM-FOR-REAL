extends Node2D

var already_played = false
# Called when the node enters the scene tree for the first time.
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pepers_remaining = get_tree().get_nodes_in_group("peppers")
	
	if pepers_remaining.is_empty():
		$"../blah blah blah, science science sience, ficker/Area2D/CollisionShape2D".disabled = true
		$"../blah blah blah, science science sience, ficker".play("win")
		Global.minigame_won = true
