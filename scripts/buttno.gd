extends Button

@onready var asd: RichTextLabel = $"../text"


func _ready() -> void:
	pass 
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	$"../DenielczImmersivecontrolButtonClickSound463065".play()
	$"../SoraatwodPunch416719".play()
