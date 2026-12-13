extends TextureButton

@export_file("*.tscn") var target_scene_path := ""
@export var quit_game := false
@export var starts_new_run := false
@export var normal_texture: Texture2D
@export var hover_texture: Texture2D
@export var pressed_texture: Texture2D

func _ready() -> void:
	texture_normal = normal_texture
	texture_hover = hover_texture
	texture_pressed = pressed_texture

func _on_button_pressed() -> void:
	if starts_new_run:
		get_tree().root.set_meta("global_coins", 0)
		get_tree().root.set_meta("run_start_msec", Time.get_ticks_msec())

	if quit_game:
		get_tree().quit()
		return

	if not target_scene_path.is_empty():
		get_tree().change_scene_to_file(target_scene_path)
