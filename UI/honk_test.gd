extends Control

@onready var sprite = %TextureRect


func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property($FadeIn/RichTextLabel, "modulate", Color(1,1,1,0), 2)
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,0), 1)

func _on_button_button_up():
	%Honk.play()
	%OkButton.visible = true
	var tween = get_tree().create_tween()
	tween.tween_property(sprite, "scale", Vector2.ONE * 0.95, .05).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1.05, .1).set_trans(Tween.TRANS_ELASTIC)
	#tween.tween_interval(.1)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1, .05).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished


func _on_ok_button_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,1), 1)
	await tween.finished
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")
