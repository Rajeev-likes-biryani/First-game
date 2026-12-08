extends Line2D

@export var line_points : int = 20
@export var time_step: float = 0.01

var gravity : float  = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var bow: AnimatedSprite2D = $".."

func _ready() -> void:
	top_level = true
	points.clear()
	visible = false
	bow.aim_changed.connect( _on_aim_changed ) 
	bow.aim_started.connect( _on_aim_started )
	bow.aim_ended.connect( _on_aim_ended )
	pass

func _on_aim_started() -> void:
	visible=true
	pass

func _on_aim_ended() -> void:
	visible= false
	pass

func _on_aim_changed(pos: Vector2, dir: Vector2, POWER: float) -> void:
	global_position= pos
	clear_points()
	add_point(Vector2.ZERO)
	var current_pos: Vector2 =Vector2.ZERO
	var vel : Vector2 = dir * POWER
	for _i in range(line_points):
		current_pos += vel * time_step
		
		add_point( current_pos)
		vel.y += gravity* time_step
	pass
