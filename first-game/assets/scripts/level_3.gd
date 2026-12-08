extends Node2D

var asteroid_secne = preload("res://scenes/asteroid.tscn")
@onready var player: CharacterBody2D = $player


var MIN_X = 650
var MAX_X = 1292


func _on_asteroidtimer_timeout() -> void:
	
	var px = to_local(player.global_position).x
	if px < MIN_X or px > MAX_X:
		return
	

	
	var asteroid = asteroid_secne.instantiate()
	asteroid.position = Vector2(randf_range(MIN_X, MAX_X), -400)
	add_child(asteroid)
