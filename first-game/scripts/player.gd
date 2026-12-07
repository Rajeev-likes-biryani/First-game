extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var inv: Inv


const SPEED = 180.0
const JUMP_VELOCITY = -300.0
var is_dead = false


func _ready():
	equip_selected()

func _physics_process(delta: float) -> void:
	if is_dead:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	if is_on_floor():
		if direction == 0: 
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
func die():
	if is_dead:
		return
	is_dead = true
	animated_sprite.play("die")
	print("now playing: ", animated_sprite.animation)
	Engine.time_scale= 0.5
	await get_tree().create_timer(1.5).timeout
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	
		
	
func collect(item):
	inv.insert(item)
	
	
func _unhandled_input(event):
	for i in 3:
		if event.is_action_pressed("input_" + str(i+1)):
			if inv.selected == i:
				inv.selected = -1
			else:
				inv.selected = i
			equip_selected()
			inv.update.emit()
			
func equip_selected():
	for weapon in $weapons.get_children():
		weapon.visible = false;
	if inv.selected == -1:
		return
	var slot = inv.slots[inv.selected]
	if slot.item and $weapons.has_node(slot.item.name) :
		$weapons.get_node(slot.item.name).visible = true
		

  
