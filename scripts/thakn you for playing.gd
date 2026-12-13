extends CanvasLayer

var already_did = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $ColorRect/AnimationPlayer.current_animation == "fade_in" and already_did == false:
		already_did = true
		await $ColorRect/AnimationPlayer.animation_finished
		$"../CanvasLayer3/AnimationPlayer".play("fade_in")
		await $"../CanvasLayer3/AnimationPlayer".animation_finished
		$"../CanvasLayer3/AnimationPlayer".play("fade_out")
		await $"../CanvasLayer3/AnimationPlayer".animation_finished
		get_tree().change_scene_to_file("res://scenes/TITLE.tscn")


func _on_timer_timeout() -> void:
	$ColorRect/AnimationPlayer.play("fade_in")
