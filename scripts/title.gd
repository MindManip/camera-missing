extends TextureRect

@export var hover_scale: Vector2 = Vector2(1.1, 1.1)
@export var hover_rotation_max: float = 4.0
@export var hover_rotation_min: float = -4.0
@export var duration: float = 0.2
@onready var swoosh_audio: AudioStreamPlayer = $"../../../../swoosh audio"

var tween: Tween

func _ready() -> void:
	pivot_offset = size/2.0
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)

func on_mouse_entered():
	var rotation_variation := float([hover_rotation_min, hover_rotation_max].pick_random())
	tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", hover_scale, duration)
	tween.tween_property(self, "rotation_degrees", rotation_variation, duration)
	swoosh_audio.play()

func on_mouse_exited():
	tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale", Vector2.ONE, duration)
	tween.tween_property(self, "rotation_degrees", 0.0, duration)
