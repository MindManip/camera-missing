extends Interactable
class_name ResetButton

@onready var idle_sprite: Sprite2D = $"Idle Sprite"
@onready var pushed_sprite: Sprite2D = $"Pushed Sprite"
var pushed := false
signal reset_buttons

func _ready() -> void:
	super._ready()
	idle_sprite.visible = true
	pushed_sprite.visible = false

func action():
	if pushed:
		return
	pushed = true
	idle_sprite.visible = false
	pushed_sprite.visible = true
	reset_buttons.emit()
