extends Area2D
class_name EndArea

signal end_level

func _on_body_entered(body: Node2D) -> void:
	if body is Pointer:
		end_level.emit()
