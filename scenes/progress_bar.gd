extends ProgressBar
@onready var timer: Timer = $"../AbilityCooldownTime"

func _process(_delta: float) -> void:
	max_value = timer.wait_time
	value = timer.wait_time - timer.time_left
