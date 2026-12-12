extends CanvasLayer
class_name LevelEndLayer

@onready var level: Level = $".."
@onready var end_area: EndArea = $"../End Area"
var next_level: PackedScene

func _ready() -> void:
	visible = false
	end_area.end_level.connect(on_level_ended)
	next_level = level.next_level

func on_level_ended():
	get_tree().paused = true
	visible = true

func _on_next_button_pressed() -> void:
	get_tree().paused = false
	if next_level:
		get_tree().change_scene_to_packed(next_level)

func _on_quit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
