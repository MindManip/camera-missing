extends CanvasLayer
class_name TimeLayer

@export var level_time: int
@onready var timer: Timer = $Timer
@onready var seconds_label: Label = $"MarginContainer/HBoxContainer/Seconds Label"
@onready var color_bg: ColorRect = $ColorRect
@onready var contents_container: CenterContainer = $CenterContainer
@onready var end_area: EndArea = $"../End Area"
@onready var button_audio: AudioStreamPlayer = $"button audio"
@onready var late_audio: AudioStreamPlayer = $"late audio"
var active := true
signal lost_level

func _ready() -> void:
	color_bg.visible = false
	contents_container.visible = false
	timer.wait_time = level_time + 1
	timer.start()
	end_area.end_level.connect(on_level_ended)

func _process(_delta: float) -> void:
	if ! active:
		return
	seconds_label.text = str(int(timer.time_left))

func _on_timer_timeout() -> void:
	if ! active:
		return
	lost_level.emit()
	timer.stop()
	get_tree().paused = true
	color_bg.visible = true
	contents_container.visible = true
	late_audio.play()

func on_level_ended():
	active = false

func _on_try_again_button_pressed() -> void:
	get_tree().paused = false
	button_audio.play()
	await button_audio.finished
	get_tree().reload_current_scene()

func _on_quit_button_pressed() -> void:
	get_tree().paused = false
	button_audio.play()
	await button_audio.finished
	get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
