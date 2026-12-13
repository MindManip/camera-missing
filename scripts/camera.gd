extends Camera2D

@export var random_strength: float = 30.0
@export var shake_fade: float = 5.0
@onready var time_layer: TimeLayer = $"../../Time Layer"
var rng := RandomNumberGenerator.new()
var shake_strength := 0.0

func _ready() -> void:
	time_layer.lost_level.connect(on_level_lost)

func on_level_lost():
	apply_shake()

func apply_shake():
	shake_strength = random_strength

func _process(delta: float) -> void:
	if shake_strength > 0:
		shake_strength = lerpf(shake_strength, 0, shake_fade * delta)
		offset = random_offset()

func random_offset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength, shake_strength))
