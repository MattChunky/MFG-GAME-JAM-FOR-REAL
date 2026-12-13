extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("plate")
	$"plate_sprite/CHICKEN 1".frame = 0
	
	await $plate_sprite/AnimationPlayer.animation_finished
	$"../Node2D".already_did = false
	$"../Node2D".plate_empty = false
	$"../Node2D".can_do = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
