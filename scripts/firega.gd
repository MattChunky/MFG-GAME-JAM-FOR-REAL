extends Node2D

var already_did_death = false
var already_did_chill = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $fairy.dead == true and already_did_death == false:
		Global.minigame_won = false
		already_did_death = true
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
	if $fairy.chill_guy == true and !already_did_chill:
		Global.minigame_won = true
		Global.win_minigame()
		already_did_chill = true
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
