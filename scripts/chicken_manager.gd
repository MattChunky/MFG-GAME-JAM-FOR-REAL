extends Node2D

const EATING_PARTICLES = preload("res://scenes/props/eating_particles.tscn")
var plate_empty:= false
const PLATE = preload("uid://psv5ud7042b6")
var already_did:= false
var can_do:= false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../CanvasLayer2/Button".disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click") and already_did == false:
		if $"../plate/plate_sprite/CHICKEN 1".frame >= 10 and already_did == false:
			already_did = true
			$"../plate/plate_sprite/CHICKEN 1".frame = ($"../plate/plate_sprite/CHICKEN 1".frame + 1)
			plate_empty = true
			BiggBossNovaV1.stop()
			_ready_for_labelle()
			
		else:
			
			can_do = true
			
			if !plate_empty and $"../plate/plate_sprite/AnimationPlayer".is_playing() == false:
				$"../plate/plate_sprite/CHICKEN 1".frame = ($"../plate/plate_sprite/CHICKEN 1".frame + 1)
				$"../plate/plate_sprite/CHICKEN 1/AudioStreamPlayer2D".play()
				$"../plate/plate_sprite/CHICKEN 1/AudioStreamPlayer2D".pitch_scale += .1
				var eating_instance = EATING_PARTICLES.instantiate()
				eating_instance.position = get_global_mouse_position()
				add_child(eating_instance)
			else:
				pass
		
	else:
		pass
func _ready_for_labelle() -> void:
	
	plate_empty = true
	$"../CanvasLayer2/Button".disabled = false
