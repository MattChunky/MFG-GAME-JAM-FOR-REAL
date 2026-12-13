extends Button

const PLATE = preload("uid://psv5ud7042b6")
var score:= 0
var can_spawn_plate:= true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	disabled = true
	var anim_tex: AnimatedTexture = $".".icon
	var active_texture: Texture2D = anim_tex.get_frame_texture(anim_tex.current_frame)
	anim_tex.current_frame = 1
	score += 1
	$"../../plate/plate_sprite/AnimationPlayer".play("plate_slide_out")
	$AudioStreamPlayer2D.play()
	await $"../../plate/plate_sprite/AnimationPlayer".animation_finished
	for plate in get_tree().get_nodes_in_group("plate"):
		plate.queue_free()
	
	await get_tree().process_frame
	if can_spawn_plate:
		anim_tex.current_frame = 0
		var plate_instance = PLATE.instantiate()
		get_tree().current_scene.add_child(plate_instance, true)
		plate_instance.name = "plate"

	
	print("instantied chicken! here it is:")
	
