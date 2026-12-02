extends Node
var score: int = 0
var unlocked: int = 0
func add_score(points: int) -> void:
	score +=points
	print(score)
