#this is the opening scene of the game
#there is a button which plays the default honk sound
#this allows the player to adjust their volume to an ideal level

extends Control

@onready var button_texture : TextureRect = %TextureRect
@onready var fade : ColorRect = %Fade
@onready var honk: AudioStreamPlayer = %Honk
@onready var ok_button: default_button = %OkButton
@onready var intro_label: RichTextLabel = %IntroLabel

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(intro_label, "modulate", Color(1,1,1,0), 2.5)
	await tween.finished
	fade.fade_in(1)

func _on_button_button_up() -> void:
	honk.play()
	ok_button.visible = true
	var tween = get_tree().create_tween()
	tween.tween_property(button_texture, "scale", Vector2.ONE * 0.95, .05).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(button_texture, "scale", Vector2.ONE * 1.05, .1).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(button_texture, "scale", Vector2.ONE * 1, .05).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished

func _on_ok_button_button_up() -> void:
	await fade.fade_out()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")
