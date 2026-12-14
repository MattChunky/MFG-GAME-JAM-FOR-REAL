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
	if Global.current_stage_in_game == 1 and !BoilerRoom.playing:
		BoilerRoom.play()
	await $"../../plate/plate_sprite/AnimationPlayer".animation_finished
	await get_tree().process_frame
	$"../../CanvasLayer/ColorRect/AnimationPlayer".play("fadein")
	await $"../../CanvasLayer/ColorRect/AnimationPlayer".animation_finished
	
	if get_tree().current_scene.name == "EATING PLATE 1":
		get_tree().change_scene_to_file("res://scenes/microgames/flick the pepper.tscn")
	elif get_tree().current_scene.name == "EATING PLATE 2":
		get_tree().change_scene_to_file("res://scenes/microgames/DONT SCREAM.tscn")
	elif get_tree().current_scene.name == "EATING PLATE 3":
		get_tree().change_scene_to_file("res://scenes/microgames/DONT TAKE THE MILK.tscn")
	elif get_tree().current_scene.name == "EATING PLATE 4":
		get_tree().change_scene_to_file("res://scenes/microgames/FIREGA.tscn")

	
	print("instantied chicken! here it is:")
	
