extends Control

var is_setup = false
var clown_data

signal clown_panel_clicked()

func _ready():
	%Sprite2D.visible = false

func setup(_clown_data):
	is_setup = true
	clown_data = _clown_data
	%Sprite2D.frame = clown_data.sprite_atlas
	%Sprite2D.visible = true
	%RichTextLabel.text = "[pulse freq=5.0 color=#ffffffCC ease=-2.0][center]" + clown_data.clown_name + "[/center][/pulse]"
	%Honk.stream = clown_data.honk
	%QuietHonk.stream = clown_data.honk

func clear():
	is_setup = false
	clown_data = null
	%Sprite2D.visible = false
	%RichTextLabel.text = ""
	#%Honk.stream = clown_data.honk
	#%QuietHonk.stream = clown_data.honk

func _on_mouse_over_area_mouse_entered():
	print("mouse entered")
	if is_setup:
		%QuietHonk.play()
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(%RichTextLabel, "visible_ratio", 1, .2)
		tween.parallel().tween_property(%Sprite2D, "scale", Vector2.ONE * 1.1, .1)

func _on_mouse_over_area_mouse_exited():
	if is_setup:
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(%RichTextLabel, "visible_ratio", 0, .2)
		tween.parallel().tween_property(%Sprite2D, "scale", Vector2.ONE, .1)

func _on_mouse_over_area_gui_input(event):
	if event is InputEventMouseButton and event.button_mask == 0 and is_setup:
		clown_panel_clicked.emit(clown_data, global_position)
		%Honk.play()
