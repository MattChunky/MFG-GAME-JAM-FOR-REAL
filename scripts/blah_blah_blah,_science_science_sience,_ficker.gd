extends AnimatedSprite2D

var mousex
var mousey

var colliding
var pepper_collision
var pepper_count:= 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$".".position = get_global_mouse_position()
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if colliding == true and pepper_collision.name.begins_with("pepper") and Global.minigame_won == false:
					pepper_collision._on_death()
					pepper_count += 0.06
					$"../AudioStreamPlayer2D2".pitch_scale += pepper_count
					$"../AudioStreamPlayer2D2".play()
				$".".frame = 1
				print("(when you get hit with the greenscreen of amneisa) hello, hello? hello? hello-")
			else:
				$".".frame = 0

func _on_area_2d_body_entered(body: Node2D) -> void:
	pepper_collision = body
	colliding = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	pepper_collision = body
	colliding = false
