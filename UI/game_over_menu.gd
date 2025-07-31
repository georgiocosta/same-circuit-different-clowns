extends Control

@onready var center_container = %CenterContainer

func _on_visibility_changed():
	if visible == true:
		modulate = Color(1,1,1,0)
		center_container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .5).set_trans(Tween.TRANS_CUBIC)
		tween.parallel().tween_property(center_container, "position", Vector2.ZERO, .5).set_trans(Tween.TRANS_CUBIC)

func _on_restart_button_button_up():
	get_tree().paused = false
	get_tree().reload_current_scene()
