extends Control

@onready var timer: Timer = $Timer
var area_colliding:= false
const QTE = preload("res://scenes/props/qte.tscn")

@export var reach_speed_increase: Array[float] = [
	0.03, 0.05, 0.07, 0.09, 0.1, 0.14, 0.16
]





var keyList = [
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "E", "keyCode": KEY_E},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	{"keyString": "Q", "keyCode": KEY_Q},
	#18 of these jawns
]

var count = 0
var keyPressedList = []

func _ready() -> void:
	Global.QTE_score = 0		
func _on_timer_timeout() -> void:
	if count == keyList.size():
		if area_colliding == false:
			Global.minigame_won = true
			Global.minigames_won +=1
			Global.win_minigame()
		timer.stop()

		$CanvasLayer/ColorRect/AnimationPlayer.play("fadein")
		await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://scenes/main_home.tscn")
		return
	
	var keyNode = QTE.instantiate()
	
	keyNode.finished.connect(_on_key_finished)
	keyNode.keyCode = keyList[count].keyCode
	keyNode.keyString = keyList[count].keyString
	
	
	add_child(keyNode)
	
	
	count += 1


func _on_key_finished(keySuccsess):
	keyPressedList.append(keySuccsess)

func _process(delta: float) -> void:
	if not count == keyList.size():
		$KING_HAND.position.x += 0.07
	
		


func _on_area_2d_area_entered(area: Area2D) -> void:
	area_colliding = true
	Global.minigame_won = false
	$CanvasLayer/ColorRect/AnimationPlayer.play("fadein")
	await $CanvasLayer/ColorRect/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://scenes/main_home.tscn")
