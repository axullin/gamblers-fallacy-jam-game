extends PanelContainer

@export_file("*.tscn") var target_scene_path := ""
@export var quit_game := false


func _on_button_pressed() -> void:
	if quit_game:
		get_tree().quit()
		return

	if not target_scene_path.is_empty():
		get_tree().change_scene_to_file(target_scene_path)
