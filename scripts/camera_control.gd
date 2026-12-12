extends CharacterBody2D
class_name CameraControl

@onready var pointer: CharacterBody2D = $pointer
@onready var camera: Camera2D = $Camera

var camera_speed := 750.0
var cam_dir: Vector2
var motion: Vector2
var is_active := true

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	cam_dir = Input.get_vector("left","right", "up", "down")
	cam_dir = cam_dir.normalized()
	velocity = cam_dir * camera_speed
	move_and_slide()
