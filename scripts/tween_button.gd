extends Button
class_name TweenButton

@export var audio: AudioStreamPlayer2D
@export var hover_scale: Vector2 = Vector2(1.05, 1.05)
@export var hover_rotation: float = 4.0
@export var duration: float = 0.3
var tween: Tween

func _ready() -> void:
	pivot_offset = size/2.0
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)

func on_mouse_entered():
	var scale_variation := randf_range(-0.03, 0.03)
	var rotation_variation := randf_range(-2.0, 1.0)
	tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", hover_scale + Vector2(scale_variation, scale_variation), duration)
	tween.tween_property(self, "rotation_degrees", hover_rotation + rotation_variation, duration)

func on_mouse_exited():
	tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2.ONE, duration)
	tween.tween_property(self, "rotation_degrees", 0.0, duration)
