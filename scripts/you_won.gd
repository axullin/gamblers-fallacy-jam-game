extends Control

@onready var time_label: Label = $TimeLabel


func _ready() -> void:
	var ms: int = get_tree().root.get_meta("run_time_msec", 0)
	time_label.text = "Time: %02d:%02d.%02d" % [ms / 60000, (ms / 1000) % 60, (ms / 10) % 100]
