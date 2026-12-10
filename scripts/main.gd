extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/TEXT2.text = "[shake] [wave]" + str(Global.minigames_won)
	if Global.minigame_won == true:
		$CanvasLayer/TEXT.text = "[shake] [wave] you won you cool perosn"
	else:
		$CanvasLayer/TEXT.text = "[shake] [wave] you lost you loser"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	$scene_manager._switch_scenes()
	print("timer timeout if you didnt teleoeprot its not because of the timr, vheck your scenemanger scritp")
