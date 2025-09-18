#a button used to represent a specific clown based on its ClownData
#used in the clownlection and in clown_thumb_container, the latter of which is used in the pause_menu

extends Control

@onready var sprite : Sprite2D = %Sprite2D
@onready var name_label : RichTextLabel = %RichTextLabel
@onready var honk : AudioStreamPlayer = %Honk
@onready var quiet_honk : AudioStreamPlayer = %QuietHonk

var is_setup : bool = false
var clown_data : ClownData

signal clown_panel_clicked()

func _ready() -> void:
	sprite.visible = false

func setup(_clown_data : ClownData) -> void:
	is_setup = true
	clown_data = _clown_data
	sprite.frame = clown_data.sprite_atlas
	sprite.visible = true
	name_label.text = "[pulse freq=5.0 color=#ffffffCC ease=-2.0][center]" + clown_data.clown_name + "[/center][/pulse]"
	honk.stream = clown_data.honk
	quiet_honk.stream = clown_data.honk

func clear() -> void:
	is_setup = false
	clown_data = null
	sprite.visible = false
	name_label.text = ""

func _on_mouse_over_area_mouse_entered() -> void:
	#print("mouse entered")
	if is_setup:
		quiet_honk.play()
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(name_label, "visible_ratio", 1, .2)
		tween.parallel().tween_property(sprite, "scale", Vector2.ONE * 1.1, .1)

func _on_mouse_over_area_mouse_exited() -> void:
	if is_setup:
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(name_label, "visible_ratio", 0, .2)
		tween.parallel().tween_property(sprite, "scale", Vector2.ONE, .1)

func _on_mouse_over_area_gui_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_mask == 0 and is_setup:
		clown_panel_clicked.emit(clown_data, global_position)
		honk.play()
