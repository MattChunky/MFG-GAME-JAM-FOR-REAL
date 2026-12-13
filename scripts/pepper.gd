extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("peppers")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#heh im so pro, i used an underscore before the function
func _on_death() -> void:
	$pepper.animation = "death"
	$"../pepper3/AudioStreamPlayer2D".play()
	$killzone_collision.disabled = false
	$CollisionShape2D.disabled = true
	gravity_scale = 5
