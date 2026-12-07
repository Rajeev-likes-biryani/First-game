extends Area2D

@export var fall_speed: float = 80.0

var velocity := Vector2.ZERO
var bounces := 0 
const MAX_bounces := 2

func _ready() -> void:
	velocity = Vector2(0, fall_speed)

func _physics_process(delta: float) -> void:
	position += velocity * delta
	


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()
	queue_free()

func deflect(normal: Vector2 ) -> void:
	bounces += 1
	if bounces > MAX_bounces :
		queue_free()
		return
	velocity = velocity.bounce(normal) * 0.75
