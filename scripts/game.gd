extends Node2D

@onready var level_timer: Timer = get_node_or_null("Timer") as Timer


func _ready() -> void:
	if level_timer:
		level_timer.start()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
