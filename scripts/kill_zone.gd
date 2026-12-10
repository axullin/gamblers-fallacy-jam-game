extends Area2D
@onready var time_dead: Timer = $"time dead"

func _on_body_entered(body):
	$"time dead".start()
	print("dead")

func _on_time_dead_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	print("reset")
