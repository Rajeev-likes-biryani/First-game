extends Control

@onready var inv: Inv = preload("res://inventory/items/Playerinv.tres")
@onready var slots: Array = $NinePatchRect/GridContainer.get_children()

var is_open = false

func _ready():
	inv.update.connect(update_slots)
	update_slots()
	close()
	
func update_slots():
	for i in range(min(inv.slots.size(),slots.size())):
		slots[i].update(inv.slots[i])
	for i in slots.size():
		slots[i].modulate = Color(1.4, 1.4, 1.4) if i == inv.selected else Color.WHITE
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("invOpen"):
		if is_open:
			close()
		else:
			open()
	
func open():
	print("OPEN called by:")
	print_stack()
	self.visible = true
	is_open = true	
	
func close():
	self.visible = false
	is_open = false
	
