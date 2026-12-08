extends Node2D

@export var fall_speed: float = 100


@onready var trigger_area: Area2D = $"trigger area"
@onready var static_body_2d: StaticBody2D = $StaticBody2D
@onready var fall_timer: Timer = $"fall-timer"
@onready var selfdestructtimer: Timer = $Selfdestructtimer

var is_falling: bool = false


func _process(delta: float) -> void:
	if is_falling:
		global_position.y += fall_speed * delta

func _on_trigger_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("player landed")
		trigger_area.set_deferred("monitoring", false)
		fall_timer.start()


func _on_falltimer_timeout() -> void:
	print("platform falling")
	is_falling = true
	
	if static_body_2d != null :
		static_body_2d.collision_layer = 0
		static_body_2d.collision_mask = 0
		
	selfdestructtimer.start()
	
	
func _on_selfdestructtimer_timeout() -> void:
	queue_free()
	
@export var fall_delay: float = 0.2

func _ready():
	fall_timer.wait_time = fall_delay
	

 
