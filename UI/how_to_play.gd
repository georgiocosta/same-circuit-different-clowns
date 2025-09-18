extends Control

@onready var fade : ColorRect = %Fade
@onready var gif_animation_player: AnimationPlayer = %GifAnimationPlayer

func _ready() -> void:
	fade.fade_in()
	gif_animation_player.play("disposal")

func _on_button_button_up() -> void:
	await fade.fade_out()
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")
