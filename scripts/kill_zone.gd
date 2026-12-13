extends Area2D
@onready var death_timer: Timer = $TimeDead


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player") or not death_timer.is_stopped():
		return

	set_deferred("monitoring", false)
	death_timer.start()


func _on_time_dead_timeout() -> void:
	get_tree().root.set_meta("game_over_reason", "You fell!")
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
