extends CharacterBody2D
class_name Pointer

@onready var camera: Camera2D = $"../Camera"
@onready var cam_control: CameraControl = $".."

var pointer_speed := 500.0
var pointer_dir: Vector2

func _physics_process(_delta: float) -> void:
	pointer_dir = Input.get_vector("in left","in right", "in up", "in down")
	pointer_dir = pointer_dir.normalized()
	velocity = pointer_dir * pointer_speed
	move_and_slide()
