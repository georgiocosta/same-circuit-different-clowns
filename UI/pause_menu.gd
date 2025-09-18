extends Control

@onready var clown_thumb_container : GridContainer = %ClownThumbContainer
@onready var clown_panel : Control = %ClownPanel
@onready var container: Control = %Container
@onready var pause_sound: AudioStreamPlayer = %PauseSound

var is_paused : bool = false
var music : Node

func _ready() -> void:
	music = get_tree().get_first_node_in_group("music")
	get_viewport().focus_exited.connect(focus_lost)
	for clown_thumb in clown_thumb_container.get_children():
		clown_thumb.clown_panel_clicked.connect(setup_clown_panel)

func _process(_delta : float) -> void:
	if Input.is_action_just_pressed("pause"):
		pause()

func pause() -> void:
	pause_sound.play()
	music.pause(is_paused)
	#Unpausing
	if is_paused:
		if get_tree().paused == false:
			return
		get_tree().paused = false
		is_paused = false
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,0), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(container, "position", Vector2(0, 1000), .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN)
		await tween.finished
		visible = false
		clown_panel.visible = false
	#Pausing
	else:
		if get_tree().paused == true:
			return
		get_tree().paused = true
		is_paused = true
		visible = true
		modulate = Color(1,1,1,0)
		container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(container, "position", Vector2.ZERO, .1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN_OUT)

func _on_resume_button_button_up() -> void:
	pause()

func _on_restart_button_button_up() -> void:
	await get_parent().fade.fade_out()
	pause()
	get_tree().reload_current_scene()

func _on_quit_button_button_up() -> void:
	await get_parent().fade.fade_out()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")

func setup_clown_panel(clown_data : ClownData, origin : Vector2) -> void:
	clown_panel.setup(clown_data)
	clown_panel.scale = Vector2.ZERO
	clown_panel.visible = true
	clown_panel.position = origin
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.parallel().tween_property(clown_panel, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(clown_panel, "position", Vector2(500, 225), .2).set_trans(Tween.TRANS_ELASTIC)

func focus_lost() -> void:
	if !is_paused:
		pause()
