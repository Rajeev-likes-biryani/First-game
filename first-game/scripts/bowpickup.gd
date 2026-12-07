extends Area2D

@export var item: invItem 
@export var coins_needed := 13
@onready var game_manager: Node = %"game-manager"

func _ready():
	visible = false
	set_deferred("monitoring", false)
	
func _process(_delta):
	if not visible and game_manager.score >= coins_needed:
		visible = true
		monitoring = true
		

func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		body.collect(item)
		queue_free()
		
