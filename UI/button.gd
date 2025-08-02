class_name default_button

extends Node

func _on_mouse_entered():
	#print("mouse entered")
	$MouseOverSound.play()

func _on_button_up():
	$ClickSound.play()
