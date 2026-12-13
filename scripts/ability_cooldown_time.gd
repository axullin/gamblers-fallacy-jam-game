extends Timer
@onready var timer: Timer = $Timer
@onready var bar: ProgressBar = $ProgressBar

func _process(_delta: float) -> void:
	bar.max_value = timer.wait_time
	bar.value = timer.wait_time - timer.time_left
