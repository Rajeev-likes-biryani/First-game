extends AnimatedSprite2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const ARROW = preload("uid://dqfummxna1s4q")
@onready var bow: AnimatedSprite2D = $"."

const SPEED = 180.0
const JUMP_VELOCITY = -300.0

var POWER = 100
var aim_direction: Vector2 = Vector2.ZERO
var fire_position: Vector2 = Vector2.ZERO

var aimming: bool = false

signal aim_started()
signal aim_changed( pos : Vector2, dir :  Vector2, pow:float)
signal aim_ended()

func _process(_delta: float) -> void:
	if not visible:
		aimming = false
		return
	bow.look_at(get_global_mouse_position())
	bow.flip_v = get_global_mouse_position().x < global_position.x
	
	if aimming:
		aim_direction = Vector2.from_angle(bow.rotation)
		fire_position = global_position + aim_direction * 20
		POWER = clampf(POWER + _delta * 750 , 100 , 1000)
		bow.animation = "charge"
		var frame_count = bow.sprite_frames.get_frame_count("charge")
		var progress = min((POWER - 100) / (2000 - 100) * 3, 1.0)
		bow.frame = int(progress * (frame_count - 1))
		aim_changed.emit(fire_position, aim_direction, POWER)
		
		
func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		aimming = false
		return
	if event.is_action_pressed("Shoot"):
		POWER = 100
		aimming = true
		aim_started.emit()
	elif event.is_action_released("Shoot"):
		aimming = false
		bow.animation = "idle"
		aim_ended.emit()
		fire_arrow()
		
func fire_arrow() -> void:
	var new_arrow = ARROW.instantiate()
	new_arrow.global_position = fire_position
	new_arrow.velocity = aim_direction * POWER
	get_tree().current_scene.add_child(new_arrow)
