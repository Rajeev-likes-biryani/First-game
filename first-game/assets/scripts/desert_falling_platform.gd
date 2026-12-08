extends Node2D

@export var fall_speed = 100


@onready var static_body_2d: StaticBody2D = $StaticBody2D
@onready var trigger_area: Area2D = $trigger_area
@onready var fall_timer: Timer = $fall_timer
@onready var selfdestructtime: Timer = $Selfdestructtime

var is_falling : bool = false

func _process(delta: float) -> void:
	if is_falling:
		global_position.y += fall_speed * delta
		
func _on_trigger_area_area_entered(area: Area2D) -> void:
	print("trigger touched by: ", area.name, " | groups: ", area.get_groups())
	if area.is_in_group("map-destroyer"):
		print("fall-started")
		trigger_area.set_deferred("monitoring", false)
		fall_timer.start()

		
func _on_fall_timer_timeout() -> void:
	print("platform falling")
	is_falling = true
		
	if static_body_2d != null :
		static_body_2d.collision_layer = 0
		static_body_2d.collision_mask = 0
	selfdestructtime.start()
	
func _on_selfdectructtime_timeout():
	queue_free()
	
@export var fall_delay: float = 0.2

func _ready():
	fall_timer.wait_time = fall_delay
