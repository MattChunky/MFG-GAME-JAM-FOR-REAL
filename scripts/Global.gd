extends Node

var minigame_won: bool
var minigames_won: int
var current_stage: int = 0
const MAX_STAGES: int = 11
var QTE_score: int
var lives:= 4
#const STAGES:= [
	#{"count": 2, "speed": 1.0}, 
	#{"count": 3, "speed": 1.3},
	#{"count": 3, "speed": 1.5},
	#{"count": 3, "speed": 1.8},
	#{"count": 4, "speed": 2.0},
	#{"count": 4, "speed": 2.0},
	#{"count": 5, "speed": 2.1},
	#{"count": 5, "speed": 2.2},
	#{"count": 5, "speed": 2.3},
	#{"count": 5, "speed": 2.4},
	#{"count": 6, "speed": 2.5},
#]

const MICROGAMES: Array[PackedScene] = [
	preload("res://scenes/microgames/DONT SCREAM.tscn"),
	preload("res://scenes/microgames/DONT TAKE THE MILK.tscn"),
]
func _add_score_QTE():
	QTE_score += 1 

func win_minigame() -> void:
	current_stage = mini(current_stage + 1, MAX_STAGES - 1)
	Engine.time_scale += 0.1
	print("time changed")
func lose_minigame() -> void:
	lives -= 1
func reset_run() -> void:
	current_stage = 0
