extends CharacterBody2D

@export var flap_force:= 50.0
@export var fall_speed:= 1000

var dead = false
var chill_guy = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

#haha flapy bird ahahaha
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dead == true or chill_guy == true:
		$CollisionShape2D.disabled = true
		print("chill guy")
		return
	velocity.y += fall_speed * delta
	if Input.is_action_just_pressed("click"):
		velocity.y = flap_force
	rotation = clamp(velocity.y * 0.0015, -0.5, 0.2)
	move_and_slide()
	
func _flap() -> void:
	$AnimatedSprite2D.frame = 1
	velocity.y * flap_force
	await get_tree().create_timer(1.0).timeout
	$AnimatedSprite2D.frame = 0
