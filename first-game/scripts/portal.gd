extends Area2D

@export_file("*.tscn") var next_level: String

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().call_deferred("change_scene_to_file", next_level)
