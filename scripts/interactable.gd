extends Area2D
class_name Interactable

var active := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("action"):
		if ! active:
			return
		action()

func action():
	pass

func _on_body_entered(body: Node2D):
	if body is Pointer:
		active = true

func _on_body_exited(body: Node2D):
	if body is Pointer:
		active = false
