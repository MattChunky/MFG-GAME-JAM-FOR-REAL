extends RichTextLabel

const ENDING = preload("res://scenes/ENDING.tscn")
var alreadydone:= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = str($"../CanvasLayer2/Button".score)
	if $"../CanvasLayer2/Button".score >= 10 and alreadydone == false:
		alreadydone = true
		$"../Timer".paused = true
		$"../Timer2".start()
		$"../CanvasLayer2/Button".can_spawn_plate = false
		$"../CanvasLayer/ColorRect/AnimationPlayer".play("fadein")
		await $"../CanvasLayer/ColorRect/AnimationPlayer".animation_finished
		get_tree().change_scene_to_packed(ENDING)
		
