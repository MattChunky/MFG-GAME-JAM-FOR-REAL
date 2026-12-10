extends Node2D

var children
var already_played = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	children = get_child_count() 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	children = get_child_count() 
	if children == 0 and already_played == false:
		already_played = true
		$"../blah blah blah, science science sience, ficker".play("win")
