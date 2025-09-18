#this panel pops up when the player picks up a clown
#it displays the particular clown's sprite, name, and a description of its perk

extends Control

@onready var new_clown_label: RichTextLabel = %NewClownLabel
@onready var new_clown_desc: RichTextLabel = %NewClownDesc
@onready var new_clown_sprite: Sprite2D = %NewClownSprite

var clown_panel_position : Vector2

func _ready() -> void:
	clown_panel_position = position

func show_new_clown_panel(clown_data : ClownData) -> void:
	if visible == false:
		visible = true
		position = clown_panel_position + Vector2(1000, 0)
		new_clown_label.text = " [pulse freq=5.0 color=#ffffffCC ease=-2.0]got " + clown_data.clown_name + "!![/pulse]"
		new_clown_sprite.frame = clown_data.sprite_atlas
		new_clown_desc.text = " [center]" + clown_data.perk_description + "[/center]"
		new_clown_desc.visible_ratio = 0
		
		#tween in
		var clown_panel_tween = get_tree().create_tween()
		clown_panel_tween.parallel().tween_property(self, "position", clown_panel_position, .5).set_trans(Tween.TRANS_ELASTIC)
		await clown_panel_tween.finished
		
		var clown_desc_tween = get_tree().create_tween()
		clown_desc_tween.tween_property(new_clown_desc, "visible_ratio", 1, .25)
		
		await get_tree().create_timer(2).timeout
		
		#tween out
		var clown_panel_tween_out = get_tree().create_tween()
		clown_panel_tween_out.parallel().tween_property(self, "position", clown_panel_position + Vector2(1000, 0), .5).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		await clown_panel_tween_out.finished
		
		visible = false
