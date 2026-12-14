extends Node2D

@export var spiceometer: float = 5.0
@export var spice_speed: float

const BUTTON_1 = preload("res://sprite/DONT-SCREAM/button1.png")

const BUTTON_2 = preload("res://sprite/DONT-SCREAM/button2.png")


@onready var text: RichTextLabel = $ui/text

var won: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.minigame_won = true
	text.text = "%.2f" % spiceometer + "/10.00"
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if spiceometer < .01:
		spiceometer = 0
	if spiceometer > 9.99:
		$CanvasModulate/guy.play("dead")
		Global.minigame_won = false
		spiceometer = 10
	elif spiceometer > 7:
		$CanvasModulate/guy.play("stage 3")
	elif spiceometer > 4:
		$CanvasModulate/guy.play("stage 2")
	else:
		$CanvasModulate/guy.play("stage 1")
	


func _on_spice_timeout() -> void:
	text.text = "%.2f" % spiceometer
	#spiceometer += .01

	
	spiceometer += 0.02
	
	if $spice.wait_time < 0.01:
		$spice.wait_time = .02
	else:
		$spice.wait_time -= spice_speed
	
	if spiceometer > 10:
		spiceometer = 10
	
func _next_stage() -> void:
	if $CanvasModulate/guy.animation == &"stage 1":
		$CanvasModulate/guy.play("stage 2")
	elif $CanvasModulate/guy.animation == &"stage 2":
		$CanvasModulate/guy.play("stage 3")
	elif $CanvasModulate/guy.animation == &"stage 3":
		$CanvasModulate/guy.play("dead")


func _on_button_pressed() -> void:
	
	if spiceometer > 9.99:
		pass
	else:
		spiceometer -= .25
	


func _on_button_button_down() -> void:
	$CanvasModulate/button.icon = BUTTON_2


func _on_button_button_up() -> void:
	$CanvasModulate/button.icon = BUTTON_1


func _on_actual_timer_timeout() -> void:
	if Global.minigame_won == true:
		Global.win_minigame()
		Global.minigames_won +=1
	$CanvasLayer/ColorRect/AnimationPlayer.play("fadein")
	await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://scenes/main_home.tscn")
	
