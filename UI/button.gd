class_name default_button

extends Node

@export var boom : bool

func _on_mouse_entered():
	print("mouse entered")
	$MouseOverSound.play()

func _on_button_up():
	if boom:
		$ClickSound.play()
