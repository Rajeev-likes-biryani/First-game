extends Area2D

@onready var shield: Area2D = $"."


func _physics_process(delta: float) -> void:
	shield.look_at(get_global_mouse_position())
	monitoring = is_visible_in_tree()
	


func _on_area_entered(area: Area2D) -> void:
	print("shield touched: ", area.name, " | groups: ", area.get_groups())
	if area.is_in_group("projectiles"):
		area.deflect(Vector2.from_angle(global_rotation))
		
