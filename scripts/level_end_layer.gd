extends CanvasLayer
class_name LevelEndLayer

@onready var level: Level = $".."
@onready var end_area: EndArea = $"../End Area"
@onready var button_audio: AudioStreamPlayer = $"button audio"
@onready var won_audio: AudioStreamPlayer = $"won audio"
var next_level: PackedScene

func _ready() -> void:
	visible = false
	end_area.end_level.connect(on_level_ended)
	next_level = level.next_level

func on_level_ended():
	get_tree().paused = true
	visible = true
	print("working")
	won_audio.play()

func _on_next_button_pressed() -> void:
	get_tree().paused = false
	button_audio.play()
	await button_audio.finished
	if next_level:
		get_tree().change_scene_to_packed(next_level)

func _on_quit_button_pressed() -> void:
	get_tree().paused = false
	button_audio.play()
	await button_audio.finished
	get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
