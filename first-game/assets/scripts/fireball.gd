extends Area2D

var speed = 150

var bounces := 0 
const MAX_bounces := 2

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta
	
func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		queue_free()
	if body.is_in_group("player"):
		body.die()

func deflect(normal: Vector2 ) -> void:
	bounces += 1
	if bounces > MAX_bounces :
		queue_free()
		return
	rotation = transform.x.bounce(normal).angle()
