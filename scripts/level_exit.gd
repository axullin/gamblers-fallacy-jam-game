extends Area2D

signal level_exit


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return

	monitoring = false
	level_exit.emit()
