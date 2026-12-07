extends Area2D

const Coin = preload("res://scenes/coin.tscn")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _on_area_entered(area: Area2D) -> void:
	var mob = area.get_parent()
	if mob.is_in_group("Mobs"):
		var coin =  Coin.instantiate()
		coin.global_position =  mob.global_position
		get_tree().current_scene.call_deferred("add_child", coin)

		
		area.set_deferred("monitoring", false)
		area.set_deferred("monitorable", false)

		
		mob.set_process(false)
		mob.set_physics_process(false)
		if mob.has_node("shoot timer"):
			mob.get_node("shoot timer").stop()

	
		mob.scale.y = -1
		var t = mob.create_tween()
		t.tween_property(mob, "position:y", mob.position.y - 12, 0.15)
		t.tween_property(mob, "position:y", mob.position.y + 300, 0.8).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
		t.tween_callback(mob.queue_free)
		
