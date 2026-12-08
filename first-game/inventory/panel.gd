extends Panel


@onready var item_visual : Sprite2D = $"CenterContainer/Panel/item-display"
@onready var amount_text : Label = $CenterContainer/Panel/Label

func update(slot :invSlot):
	if !slot.item:
		item_visual.visible = false
		amount_text.visible = false
	else:
		 
		item_visual.visible =true
		item_visual.texture = slot.item.texture
		var tex_size = slot.item.texture.get_size()
		var fit = 16.0 / max(tex_size.x, tex_size.y)
		item_visual.scale = Vector2(fit, fit)
		if slot.amount > 1 :
			amount_text.visible = true
			amount_text.text = str(slot.amount)
		
		
