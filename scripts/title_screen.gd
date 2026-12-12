extends CanvasLayer
class_name TitleScreen

@export var first_level: PackedScene

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(first_level)
