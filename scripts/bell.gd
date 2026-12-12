extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	var anim_tex: AnimatedTexture = $".".icon
	var active_texture: Texture2D = anim_tex.get_frame_texture(anim_tex.current_frame)
	anim_tex.current_frame = 1
