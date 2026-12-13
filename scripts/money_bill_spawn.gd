extends Node2D

const MONEY_BILL = preload("res://scenes/props/money_bill.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var bill_instance = MONEY_BILL.instantiate()
	bill_instance.position = Vector2(randf_range(178, 1740), -119)
	add_child(bill_instance)


func _on_timer_2_timeout() -> void:
	$CanvasLayer/ColorRect/AnimationPlayer.play("fade_in")
	await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
