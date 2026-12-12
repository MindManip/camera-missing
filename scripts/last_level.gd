extends Node2D
class_name LastLevel

@onready var end_area: EndArea = $"End Area"

func _ready() -> void:
	end_area.end_level.connect(on_level_ended)

func on_level_ended():
	get_tree().change_scene_to_file("res://scenes/end_screen.tscn")
