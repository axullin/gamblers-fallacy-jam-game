extends Control

const Game = preload("res://scripts/game.gd")

@onready var goal_label: Label = $GoalLabel


func _ready() -> void:
	goal_label.text = "Collect %d chips to win." % Game.CHIPS_TO_WIN
