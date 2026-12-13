extends CanvasLayer
class_name TitleScreen

@export var first_level: PackedScene
@onready var button_audio: AudioStreamPlayer = $"button audio"
var active := false

func _on_play_button_pressed() -> void:
	button_audio.play()

func _on_button_audio_finished() -> void:
	get_tree().change_scene_to_packed(first_level)
