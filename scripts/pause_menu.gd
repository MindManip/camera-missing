extends CanvasLayer
class_name PauseMenu

@onready var end_area: EndArea = $"../End Area"
@onready var resume_button: Button = $"CenterContainer/VBoxContainer/Resume Button"
@onready var quit_button: Button = $"CenterContainer/VBoxContainer/Quit Button"
@onready var time_layer: TimeLayer = $"../Time Layer"
@onready var button_audio: AudioStreamPlayer = $"button audio"
@onready var pause_audio: AudioStreamPlayer = $"pause audio"
var active := true

func _ready() -> void:
	visible = false
	get_tree().paused = false
	end_area.end_level.connect(on_level_ended)
	time_layer.lost_level.connect(on_level_ended)

func _unhandled_input(event: InputEvent) -> void:
	if ! active:
		return
	if event.is_action_pressed("start"):
		if ! get_tree().paused:
			get_tree().paused = true
			visible = true
			pause_audio.play()

func on_level_ended():
	active = false

func _on_quit_button_pressed() -> void:
	get_tree().paused = false
	button_audio.play()
	await button_audio.finished
	get_tree().change_scene_to_file("res://scenes/title_screen.tscn")

func _on_resume_button_pressed() -> void:
	visible = false
	button_audio.play()
	await button_audio.finished
	get_tree().paused = false
