extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/AnimatedSprite2D/AnimationPlayer.play(str(Global.current_stage_in_game))
	$CanvasLayer/TEXT2.text = "[shake] [wave]" + str(Global.minigames_won)
	if Global.minigame_won == true:
		$CanvasLayer/TEXT.text = "[shake] [wave] PLATE CLEAN"
	else:
		$CanvasLayer/TEXT.text = "[shake] [wave] TRY AGAIN"
	if Global.current_stage_in_game == 11:
		BoilerRoom.stop()
		Danny4.play()
	await $CanvasLayer/AnimatedSprite2D/AnimationPlayer.animation_finished
	$CanvasLayer/TEXT.text = "[shake] [wave]" + str(Global.current_stage_in_game)

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	$scene_manager._switch_scenes()
	print("timer timeout if you didnt teleoeprot its not because of the timr, vheck your scenemanger scritp")
