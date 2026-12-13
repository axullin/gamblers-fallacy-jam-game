extends Node2D
# Musimy zmienic ten skrypt zeby dzialal na wiencej leveli
const CHIPS_TO_WIN := 11

@onready var level_timer: Timer = $LevelTimer
@onready var timer_label: Label = $CanvasLayer/LevelTimerDisplay
@onready var coin_count_label: Label = $CanvasLayer/CoinCountDisplay

var coins_collected := 0
var level_completed := false


func _ready() -> void:
	level_timer.start()
	for coin in get_tree().get_nodes_in_group("coin_pickups"):
		coin.connect("collected", _on_coin_collected)
	for level_exit in get_tree().get_nodes_in_group("level_exits"):
		level_exit.connect("level_exit", _on_level_exit_reached)
	coins_collected = get_tree().root.get_meta("global_coins", 0)
	if not get_tree().root.has_meta("run_start_msec"):
		get_tree().root.set_meta("run_start_msec", Time.get_ticks_msec())
	_update_coin_count()


func _process(_delta: float) -> void:
	var t := level_timer.time_left
	timer_label.text = "Time Left: %02d:%02d" % [floori(t / 60.0), int(t) % 60]


func _on_timer_timeout() -> void:
	get_tree().root.set_meta("game_over_reason", "You ran out of time!")
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")


func _on_coin_collected(value: int) -> void:
	coins_collected = get_tree().root.get_meta("global_coins", 0) + value
	get_tree().root.set_meta("global_coins", coins_collected)
	_update_coin_count()
	if coins_collected >= CHIPS_TO_WIN:
		_win()


func _update_coin_count() -> void:
	coin_count_label.text = "Chips: %d/%d" % [coins_collected, CHIPS_TO_WIN]


func _win() -> void:
	if level_completed:
		return

	level_completed = true
	level_timer.stop()
	var run_start: int = get_tree().root.get_meta("run_start_msec", Time.get_ticks_msec())
	get_tree().root.set_meta("run_time_msec", Time.get_ticks_msec() - run_start)
	get_tree().change_scene_to_file("res://scenes/you_won.tscn")


func _on_level_exit_reached() -> void:
	if level_completed:
		return

	level_completed = true
	level_timer.stop()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")
