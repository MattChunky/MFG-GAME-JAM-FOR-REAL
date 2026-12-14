extends Control

signal finished(success)

@export var keyString: String = "Q"
@export var keyCode: Key = KEY_Q
@export var eventDuration := 0.5
@export var displayDuration:= 0.5

@onready var color_rect: ColorRect = $ColorRect

@onready var key_label: RichTextLabel = $ColorRect/key_label
@onready var success_label: RichTextLabel = $ColorRect/success_label


var tween = create_tween()
var success = false
var alreadydone:= false

func _ready() -> void:
	position = Vector2(randf_range(-670.0, 610.0), randf_range(-291.0, 74.0))
	add_to_group("QTE")
	key_label.text = keyString
	color_rect.material.set_shader_parameter("value", 1.0)
	
	await _animation()
	
	if not success:
		
		$"../KING_HAND".position.x += 20
		success = false
		$ColorRect/fail_label.show()
		
		
		Global.QTE_score -= 1
		for i in range(3):
			await get_tree().process_frame
		tween.kill()
		queue_free()
		
func _animation():
	tween.tween_property(color_rect, "material:shader_parameter/value", 0, eventDuration)
	
	await tween.finished
	tween.kill()

func _input(event: InputEvent) -> void:
	if alreadydone:
		return
	
	if event is InputEventKey and event.pressed and not event.echo:
	#	alreadydone = true
	#	tween.kill()
#
	#	if event.keycode == keyCode:
	#		success = true 
	#		$"../KING_HAND".position.x -= 20
	#		success_label.show()
	#		Global._add_score_QTE()
	#		$AudioStreamPlayer2D.pitch_scale = randf_range(1.0, 1.1)
	#		$AudioStreamPlayer2D.play()
	#	else:
	#		$"../KING_HAND".position.x += 20
	#		$SoundrealityBellSoundEffect613873.play()
	#		success = false
	#		$ColorRect/fail_label.show()
	#		Global.QTE_score
		print(Global.QTE_score)
		await get_tree().create_timer(displayDuration).timeout
		finished.emit(success)
		tween.kill()
		queue_free()
		


func _on_button_pressed() -> void:
	$Button.disabled = true
	alreadydone = true
	tween.kill()
	success = true 
	$"../KING_HAND".position.x -= 20
	success_label.show()
	Global._add_score_QTE()
	$AudioStreamPlayer2D.pitch_scale = randf_range(1.0, 1.1)
	$AudioStreamPlayer2D.play()
	print(Global.QTE_score)
	await get_tree().create_timer(displayDuration).timeout
	finished.emit(success)
	queue_free()
