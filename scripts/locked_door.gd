extends StaticBody2D
class_name LockedDoor

@export var locked := true
@onready var closed_sprite: Sprite2D = $ClosedSprite
@onready var open_sprite: Sprite2D = $OpenSprite
@onready var collision: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	closed_sprite.visible = true
	open_sprite.visible = false

func _physics_process(_delta: float) -> void:
	if ! locked:
		collision.disabled = true
		closed_sprite.visible = false
		open_sprite.visible = true
	else:
		collision.disabled = false
		closed_sprite.visible = true
		open_sprite.visible = false
