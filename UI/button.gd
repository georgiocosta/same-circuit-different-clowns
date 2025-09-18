class_name default_button

extends Node

@onready var mouse_over_sound : AudioStreamPlayer = $MouseOverSound
@onready var click_sound : AudioStreamPlayer = $ClickSound

func _on_mouse_entered() -> void:
	#print("mouse entered")
	mouse_over_sound.play()

func _on_button_up() -> void:
	click_sound.play()
