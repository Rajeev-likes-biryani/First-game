extends Area2D


var triggered := false


func _on_body_entered(body: Node2D) -> void:
	if triggered:
		if overlaps_body(body):
			body.die()
		return
	if body.is_in_group("player"):
		triggered = true
		$AnimatedSprite2D.play("attack")
		await $AnimatedSprite2D.animation_finished
		if overlaps_body(body):
			body.die()
	
