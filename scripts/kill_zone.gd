extends Area2D
@onready var time_dead: Timer = $"TimeDead"

func _on_body_entered(body):
	$"TimeDead".start()
	print("dead")

func _on_time_dead_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	print("reset")
