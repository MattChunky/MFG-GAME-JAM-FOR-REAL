extends TextureRect

@onready var timer_chunk: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk
@onready var timer_chunk_2: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk2
@onready var timer_chunk_3: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk3
@onready var timer_chunk_4: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk4
@onready var timer_chunk_5: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk5
@onready var timer_chunk_6: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk6
@onready var timer_chunk_7: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk7
@onready var timer_chunk_8: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk8
@onready var timer_chunk_9: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk9
@onready var timer_chunk_10: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk10
@onready var timer_chunk_11: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk11
@onready var timer_chunk_12: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk12
@onready var timer_chunk_13: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk13
@onready var timer_chunk_14: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk14
@onready var timer_chunk_15: TextureRect = $PanelContainer/MarginContainer/HBoxContainer/TimerChunk15



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer_chunk.modulate.a = 0.0
	timer_chunk_2.modulate.a = 0.0
	timer_chunk_3.modulate.a = 0.0
	timer_chunk_4.modulate.a = 0.0
	timer_chunk_5.modulate.a = 0.0
	timer_chunk_6.modulate.a = 0.0
	timer_chunk_7.modulate.a = 0.0
	timer_chunk_8.modulate.a = 0.0
	timer_chunk_9.modulate.a = 0.0
	timer_chunk_10.modulate.a = 0.0
	timer_chunk_11.modulate.a = 0.0
	timer_chunk_12.modulate.a = 0.0
	timer_chunk_13.modulate.a = 0.0
	timer_chunk_14.modulate.a = 0.0
	timer_chunk_15.modulate.a = 0.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var elapsed: float = $actual_timer.wait_time - $actual_timer.time_left
	if elapsed > 14.5:
		timer_chunk_15.modulate.a = 1.0
	elif elapsed > 14:
		timer_chunk_14.modulate.a = 1.0
	elif elapsed > 13:
		timer_chunk_13.modulate.a = 1.0
	elif elapsed > 12:
		timer_chunk_12.modulate.a = 1.0
	elif elapsed > 11:
		timer_chunk_11.modulate.a = 1.0
	elif elapsed > 10:
		timer_chunk_10.modulate.a = 1.0
	elif elapsed > 9:
		timer_chunk_9.modulate.a = 1.0
	elif elapsed > 8:
		timer_chunk_8.modulate.a = 1.0
	elif elapsed > 7:
		timer_chunk_7.modulate.a = 1.0
	elif elapsed > 6:
		timer_chunk_6.modulate.a = 1.0
	elif elapsed > 4.9:
		timer_chunk_5.modulate.a = 1.0
	elif elapsed > 4:
		timer_chunk_4.modulate.a = 1.0
	elif elapsed > 3:
		timer_chunk_3.modulate.a = 1.0
	elif elapsed > 2:
		timer_chunk_2.modulate.a = 1.0
	elif elapsed > 1:
		timer_chunk.modulate.a = 1.0
