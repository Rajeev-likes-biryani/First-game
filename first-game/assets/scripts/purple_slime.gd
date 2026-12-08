extends Area2D

@export var fireball_scene: PackedScene
@export var shoot_range= 250
@onready var player = get_tree().get_first_node_in_group("player")


func shoot():
	if global_position.distance_to(player.global_position) > shoot_range:
		return
	
	
	var fireball= fireball_scene.instantiate()
	fireball.global_position = $Mouth.global_position
	
	var direction = player.global_position - $Mouth.global_position
	fireball.rotation = direction.angle()
	
	get_tree().current_scene.add_child(fireball)
	

	


func _on_shoot_timer_timeout() -> void:
	shoot()
