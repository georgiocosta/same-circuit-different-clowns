extends Control

@onready var sky = $Sky
@onready var bg = $BG
@onready var car = $Car

func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,0), 1)
	#await tween.finished
	
	var tween_2 = get_tree().create_tween()
	tween_2.parallel().tween_property(sky, "position", Vector2(0, 0), 1)
	tween_2.parallel().tween_property(bg, "position", Vector2(0, 40), 1.2).set_trans(Tween.TRANS_ELASTIC)#.set_ease(Tween.EASE_OUT)
	tween_2.parallel().tween_property(car, "position", Vector2(0, 40), 1.15).set_trans(Tween.TRANS_ELASTIC)#.set_ease(Tween.EASE_OUT)
	tween_2.parallel().tween_property($RichTextLabel, "position", Vector2(7, 14), 1.15).set_trans(Tween.TRANS_ELASTIC)
	tween_2.parallel().tween_property(%Buttons, "position", Vector2(0, 0), 1.1).set_trans(Tween.TRANS_ELASTIC)
	await tween_2.finished
	#%DrumRoll.stop()
	%CarAnimationPlayer.play("pulse")
	%BGAnimationPlayer.play("pulse")
	%Honk.play()
	%Music.play()

func _on_start_button_button_up():
	await fade_out()
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _on_tutorial_button_button_up():
	await fade_out()
	get_tree().change_scene_to_file("res://UI/how_to_play.tscn")

func fade_out():
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,1), 1)
	await tween.finished
