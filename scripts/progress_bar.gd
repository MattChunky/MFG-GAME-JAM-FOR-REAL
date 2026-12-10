extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$clip/TextureRect/fill.position.y = $"../..".spiceometer


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$clip/TextureRect/fill.position.y = -($"../..".spiceometer * 14)
	
