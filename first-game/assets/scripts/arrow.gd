extends CharacterBody2D

func _physics_process(delta: float) -> void:
	velocity += get_gravity() * delta
	rotation = velocity.angle()
	$Sprite2D.flip_v = velocity.x < 0
	var collision = move_and_collide(velocity * delta)
	if collision:
		set_physics_process(false)
