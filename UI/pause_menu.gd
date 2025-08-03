extends Control

@onready var clown_thumb_container = %ClownThumbContainer
@onready var clown_panel = %ClownPanel

var is_paused = false

var music

var prev_timescale = 1

func _ready():
	music = get_tree().get_first_node_in_group("music")
	get_viewport().focus_exited.connect(focus_lost)
	for clown_thumb in clown_thumb_container.get_children():
		clown_thumb.clown_panel_clicked.connect(setup_clown_panel)

func _process(delta):
	if Input.is_action_just_pressed("pause"):
		pause()

func pause():
	%PauseSound.play()
	#Unpausing
	if is_paused:
		if get_tree().paused == false:
			return
		get_tree().paused = false
		is_paused = false
		music.volume_db = 0
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,0), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(%Container, "position", Vector2(0, 1000), .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN)
		await tween.finished
		#quit_confirm_dialog.visible = false
		visible = false
		clown_panel.visible = false
		Engine.time_scale = prev_timescale
	#Pausing
	else:
		if get_tree().paused == true:
			return
		prev_timescale = Engine.time_scale
		Engine.time_scale = 1
		get_tree().paused = true
		is_paused = true
		music.volume_db = -10
		visible = true
		modulate = Color(1,1,1,0)
		%Container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(%Container, "position", Vector2.ZERO, .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN_OUT)
		#%ResumeButton.grab_focus()

func _on_resume_button_button_up():
	pause()

func _on_restart_button_button_up():
	pause()
	get_tree().reload_current_scene()

func _on_quit_button_button_up():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")

func setup_clown_panel(clown_data, origin):
	clown_panel.setup(clown_data)
	clown_panel.scale = Vector2.ZERO
	clown_panel.visible = true
	clown_panel.position = origin
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.parallel().tween_property(clown_panel, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(clown_panel, "position", Vector2(500, 225), .2).set_trans(Tween.TRANS_ELASTIC)

func focus_lost():
	if !is_paused:
		pause()
