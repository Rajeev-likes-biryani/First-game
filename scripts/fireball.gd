extends Area2D

var speed = 150

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta
	
	


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		queue_free()
	if body.is_in_group("player"):
		body.die()
