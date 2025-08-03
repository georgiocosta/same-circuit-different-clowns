extends Control

var clown_data

func setup(_clown_data):
	clown_data = _clown_data
	%ClownSprite.frame = clown_data.sprite_atlas
	%ClownNameLabel.text = "[pulse freq=5.0 color=#ffffffCC ease=-2.0][center]" + clown_data.clown_name + "[/center][/pulse]"
	%ClownPerkLabel.text = "[center]" + clown_data.perk_description + "[/center]"

func _on_panel_gui_input(event):
	if event is InputEventMouseButton and event.button_mask == 0:
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(self, "scale", Vector2.ZERO, .2).set_trans(Tween.TRANS_ELASTIC)
		await tween.finished
		visible = false
