extends Button

var areadydid = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if areadydid == false:
		$AudioStreamPlayer2D.play()

		areadydid = true
		$"../../../CanvasLayer/AnimationPlayer".play("fade_in")
		await $"../../../CanvasLayer/AnimationPlayer".animation_finished
		get_tree().change_scene_to_file("res://scenes/CUTSCENE.tscn")


func _on_button_pressed() -> void:
	pass
