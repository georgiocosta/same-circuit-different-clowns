extends Control

@onready var sky : TextureRect = $Sky
@onready var bg : TextureRect = $BG
@onready var car : TextureRect = $Car
@onready var fade : ColorRect = %Fade
@onready var title_label: RichTextLabel = %TitleLabel
@onready var buttons: Control = %Buttons
@onready var bg_animation_player: AnimationPlayer = %BGAnimationPlayer
@onready var car_animation_player: AnimationPlayer = %CarAnimationPlayer
@onready var music: AudioStreamPlayer = %Music
@onready var honk: AudioStreamPlayer = %Honk

func _ready() -> void:
	await fade.fade_in()
	
	var tween = get_tree().create_tween()
	tween.parallel().tween_property(sky, "position", Vector2(0, 0), 1)
	tween.parallel().tween_property(bg, "position", Vector2(0, 40), 1.2).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(car, "position", Vector2(0, 40), 1.15).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(title_label, "position", Vector2(7, 14), 1.15).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(buttons, "position", Vector2(0, 0), 1.1).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished
	car_animation_player.play("pulse")
	bg_animation_player.play("pulse")
	honk.play()
	music.play()

func _on_start_button_button_up() -> void:
	await fade.fade_out()
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _on_tutorial_button_button_up() -> void:
	await fade.fade_out()
	get_tree().change_scene_to_file("res://UI/how_to_play.tscn")
