#a panel to display a given clown's ClownData
#this is used in both the clownlection and the pause menu

extends Control

@onready var clown_sprite : Sprite2D = %ClownSprite
@onready var clown_name_label : RichTextLabel = %ClownNameLabel
@onready var clown_perk_label : RichTextLabel = %ClownPerkLabel

var clown_data : ClownData

func setup(_clown_data : ClownData, origin : Vector2) -> void:
	clown_data = _clown_data
	clown_sprite.frame = clown_data.sprite_atlas
	clown_name_label.text = "[pulse freq=5.0 color=#ffffffCC ease=-2.0][center]" + clown_data.clown_name + "[/center][/pulse]"
	clown_perk_label.text = "[center]" + clown_data.perk_description + "[/center]"
	scale = Vector2.ZERO
	visible = true
	position = origin
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.parallel().tween_property(self, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(self, "position", Vector2(500, 225), .2).set_trans(Tween.TRANS_ELASTIC)

func _on_panel_gui_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_mask == 0:
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(self, "scale", Vector2.ZERO, .2).set_trans(Tween.TRANS_ELASTIC)
		await tween.finished
		visible = false
