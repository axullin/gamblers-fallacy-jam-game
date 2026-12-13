extends Control

@onready var fullscreen_toggle: CheckButton = $FullscreenToggle


func _ready() -> void:
	var mode := DisplayServer.window_get_mode()
	fullscreen_toggle.button_pressed = mode in [
		DisplayServer.WINDOW_MODE_FULLSCREEN,
		DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN,
	]
	fullscreen_toggle.toggled.connect(_on_fullscreen_toggled)


func _on_fullscreen_toggled(enabled: bool) -> void:
	var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if enabled else DisplayServer.WINDOW_MODE_WINDOWED
	DisplayServer.window_set_mode(mode)
