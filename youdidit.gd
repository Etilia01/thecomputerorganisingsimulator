extends Area2D

@export var ded: Label

func _on_body_entered(body: Node) -> void:

	if body.is_in_group("player"):
		trigger_game_over()

func trigger_game_over() -> void:
	ded.show()
	get_tree().paused = true
