extends Control

const Game = preload("res://scripts/game.gd")

@onready var reason_label: Label = $ReasonLabel
@onready var time_label: Label = $TimeLabel
@onready var chips_label: Label = $ChipsLabel


func _ready() -> void:
	var run_start: int = get_tree().root.get_meta("run_start_msec", Time.get_ticks_msec())
	var ms := Time.get_ticks_msec() - run_start
	reason_label.text = get_tree().root.get_meta("game_over_reason", "You ran out of time!")
	time_label.text = "Time: %02d:%02d.%02d" % [ms / 60000, (ms / 1000) % 60, (ms / 10) % 100]
	chips_label.text = "Chips: %d/%d" % [get_tree().root.get_meta("global_coins", 0), Game.CHIPS_TO_WIN]
