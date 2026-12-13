extends Interactable
class_name DoorButton

@export var reset_button: ResetButton
@export var door: LockedDoor
@onready var idle_sprite: Sprite2D = $"Idle Sprite"
@onready var pushed_sprite: Sprite2D = $"Pushed Sprite"
@onready var on_audio: AudioStreamPlayer2D = $"on audio"
var pushed := false

func _ready() -> void:
	super._ready()
	idle_sprite.visible = true
	pushed_sprite.visible = false
	if reset_button:
		reset_button.reset_buttons.connect(on_pressed_reset)

func action():
	if pushed:
		return
	pushed = true
	idle_sprite.visible = false
	pushed_sprite.visible = true
	if door:
		door.locked = ! door.locked
	on_audio.play()

func on_pressed_reset():
	if door:
		door.locked = ! door.locked
	pushed = false
	idle_sprite.visible = true
	pushed_sprite.visible = false
