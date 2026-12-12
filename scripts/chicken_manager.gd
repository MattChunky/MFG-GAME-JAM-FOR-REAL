extends Node2D

const EATING_PARTICLES = preload("res://scenes/props/eating_particles.tscn")
var plate_empty:= false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../CanvasLayer/Button".disabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		if $"../CHICKEN 1".frame == 12:
			plate_empty = true
			_ready_for_labelle()
		else:
			$"../CHICKEN 1".frame = ($"../CHICKEN 1".frame + 1)
			if !plate_empty:
				var eating_instance = EATING_PARTICLES.instantiate()
				eating_instance.position = get_global_mouse_position()
				add_child(eating_instance)
		
	else:
		pass
func _ready_for_labelle() -> void:
	plate_empty = true
	$"../CanvasLayer/Button".disabled = false
