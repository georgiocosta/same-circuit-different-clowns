extends Control

func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,0), 1)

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
