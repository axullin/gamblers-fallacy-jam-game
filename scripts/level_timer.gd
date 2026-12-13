extends Label

@onready var timer: Timer = $LevelTimer

func _ready() -> void:
	timer.start()
	timer.timeout.connect(_on_timer_timeout)

func _process(_delta: float) -> void:
	text = "%02d:%02d" % [int(timer.time_left) / 60, int(timer.time_left) % 60]

func _on_timer_timeout() -> void:
	text = "Time's up!"
