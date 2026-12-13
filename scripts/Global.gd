extends Node

var minigame_won: bool
var minigames_won: int
var current_stage: int = 0
var current_stage_in_game: int = 1
const MAX_STAGES: int = 11
var QTE_score: int
#var lives:= 4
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
	preload("res://scenes/EATING PLATE 1.tscn"),
	preload("res://scenes/EATING PLATE 2.tscn"),
	preload("res://scenes/EATING PLATE 3.tscn"),
	preload("res://scenes/EATING PLATE 4.tscn"),
	preload("res://scenes/microgames/FINAL BOSS.tscn")
	
]
func _add_score_QTE():
	QTE_score += 1 

func win_minigame() -> void:
	current_stage = current_stage + 1
	if current_stage_in_game == 1:
		current_stage_in_game = 5
	elif current_stage_in_game == 5:
		current_stage_in_game = 7
	elif current_stage_in_game == 7:
		current_stage_in_game = 10
	elif current_stage_in_game == 10:
		current_stage_in_game = 11
func lose_minigame() -> void:
	pass
	#lives -= 1
func reset_run() -> void:
	current_stage = 0
