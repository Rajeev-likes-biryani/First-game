extends Area2D


func _on_body_entered(body: Node2D) -> void:
	print("touched by:")
	if body.is_in_group("player"):
		body.global_position = $destination.global_position
