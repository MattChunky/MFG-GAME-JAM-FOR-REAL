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
		Global.win_minigame()
		$CanvasLayer/ColorRect/AnimationPlayer.play("fadein")
		await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
	else:
		Global.minigame_won = false
		await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
