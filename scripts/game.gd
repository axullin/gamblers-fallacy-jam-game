extends Node2D

@onready var level_timer: Timer = $LevelTimer
@onready var timer_label: Label = $CanvasLayer/LevelTimerDisplay


func _ready() -> void:
	level_timer.timeout.connect(_on_timer_timeout)
	level_timer.start()


func _process(_delta: float) -> void:
	var t := level_timer.time_left
	timer_label.text = "Time Left: %02d:%02d" % [floori(t / 60.0), int(t) % 60]


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
