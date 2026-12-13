extends Node


@export var switch_to_main_scene: bool
@export var switch_to_random_minigame: bool

@export var scenes: Array[String]

@export var scene_to_go_to: int

@export var is_minigame: bool

func _ready() -> void:
	scene_to_go_to = Global.current_stage
func _switch_scenes() -> void:
	if switch_to_main_scene == true:
		print("got it boss, im switching it to a random minigame, i got the signal so if this doesnt work idk what to do")
		$"../CanvasLayer/ColorRect/AnimationPlayer".play("fadein")
		await $"../CanvasLayer/ColorRect/AnimationPlayer".animation_finished
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
	else:
		print("what koe boden")
	#if switch_to_random_minigame:
		#print("got it boss, im switching it to a random minigame, i got the signal so if this doesnt work idk what to do")
		#$"../CanvasLayer/ColorRect/AnimationPlayer".play("fadein")
		#await $"../CanvasLayer/ColorRect/AnimationPlayer".animation_finished
		#get_tree().change_scene_to_file(scenes.pick_random())
	if switch_to_random_minigame:
		$"../CanvasLayer/ColorRect/AnimationPlayer".play("fadein")
		await $"../CanvasLayer/ColorRect/AnimationPlayer".animation_finished
		get_tree().change_scene_to_packed(Global.MICROGAMES[Global.current_stage])
	else:
		print("what koe boden")
