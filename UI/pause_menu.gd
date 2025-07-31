extends Control

var is_paused = false

func _process(delta):
	if Input.is_action_just_pressed("pause"):
		pause()

func pause():
	%PauseSound.play()
	if is_paused:
		get_tree().paused = false
		is_paused = false
		#music.volume_db = -10
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,0), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(%Container, "position", Vector2(0, 1000), .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN)
		await tween.finished
		#quit_confirm_dialog.visible = false
		visible = false
	else:
		get_tree().paused = true
		is_paused = true
		#music.volume_db = -20
		visible = true
		modulate = Color(1,1,1,0)
		%Container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(%Container, "position", Vector2.ZERO, .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN_OUT)
		#%ResumeButton.grab_focus()


func _on_button_button_up():
	pause()
