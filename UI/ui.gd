class_name UI
extends CanvasLayer

const HUD_CLOWN = preload("res://Entities/hud_clown.tscn")
const CLOWN = preload("res://Entities/Clowns/clown.tscn")

@onready var hud_clowns = %HUDClowns
@onready var new_clown_panel = %NewClownPanel

@onready var clownlection_container = %ClownlectionContainer
@onready var clownlection = %Clownlection
@onready var clown_panel = $ClownlectionContainer/ClownPanel

@onready var time_added_label = %TimeAddedLabel

@export var player : RigidBody3D

var music

#time variables
var time = 60
var total_time = 0
var last_tick

var clownt = 0 : set = _set_clownt
var max_clowns = 10

var clown_panel_position

func _ready():
	%HUDCarAnimationPlayer.play("RESET")
	last_tick = Time.get_ticks_msec()
	clown_panel_position = new_clown_panel.position
	player.on_jump.connect(jump_hud_car)
	player.on_jump.connect(quiet_honk)
	player.on_land.connect(quiet_honk)
	music = get_tree().get_first_node_in_group("music")
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,0), 1)
	await tween.finished
	
	for clown_thumb in clownlection.grid_container.get_children():
		clown_thumb.clown_panel_clicked.connect(setup_clown_panel)
	get_tree().paused = true
	
	await %StartButton.button_up

	clownlection.grid_container.visible = false
	clown_panel.visible = false
	$ClownlectionContainer/RichTextLabel.visible = false
	%StartButton.visible = false
	%ReadyAnimationPlayer.play("ready")
	%ReadySound.play()
	await %ReadyAnimationPlayer.animation_finished
	
	get_tree().paused = false
	clownlection_container.visible = false
	var clown_data = clown_panel.clown_data.copy()
	
	await get_tree().create_timer(.1).timeout
	add_clown(clown_data)
	music.play_next_song()

func _process(delta):
	if time >= 0:
		time -= delta
		total_time += delta
		
		var ms = fmod(time,1) * 1000
		var seconds = fmod(time,60)
		var minutes = fmod(time, 3600) / 60
		var str_elapsed = "%02d:%02d:%03d" % [minutes, seconds, ms]
		
		#var elapsed_ms = Time.get_ticks_msec() - last_tick
		#time -= (elapsed_ms - time_offset)
		#var ms = fmod(time, 1000)
		#var seconds = floor(fmod(time / 1000, 60))
		#var minutes = fmod(time / 60, 60)
		#var str_elapsed = "%02d : %02d : %02d" % [minutes, seconds, ms]
		
		var i = 0
		for digit in str_elapsed:
			if %TimerContainer.get_children().size() > i:
				%TimerContainer.get_children()[i].text = "[center]" + digit + "[/center]"
			i += 1
		
		var last_tick = Time.get_ticks_msec()
		
		%HUDCar.scale.x = player.sprite.scale.x
		%HUDCar.scale.y = player.sprite.scale.y
		%SpeedLines.material.set("shader_parameter/line_density", clampf((Vector2(player.linear_velocity.x, player.linear_velocity.z).length() / (player.acceleration * 1.25)), 0, .5))
		if Input.is_action_just_pressed("eject"):
			eject_random_clown()
	else:
		display_game_over()

func add_clown(clown_data):
	clownt += 1
	
	if clownt > max_clowns:
		eject_random_clown()
	
	Global.meet_clown(clown_data)
	
	var hud_clown = HUD_CLOWN.instantiate()
	hud_clowns.add_child(hud_clown)
	hud_clown.clown_data = clown_data.copy()
	hud_clown.car = %HUDCar
	hud_clown.setup()
	hud_clown.honk.stream = clown_data.honk
	hud_clown.quiet_honk.stream = clown_data.honk
	hud_clown.global_position = %HUDCar.global_position + %HUDCar.size / 2
	hud_clown.ui = self
	
	Perks.call_perk(clown_data.perk_name, true)
	
	if clownt <= max_clowns:
		update_clown_thumbnails()
	
	if clownt > 1:
		show_new_clown_panel(clown_data)

func remove_clown(clown):
	clownt -= 1
	update_clown_thumbnails()
	Perks.call_perk(clown.clown_data.copy().perk_name, false)
	if clownt <= 0:
		await clown.tree_exited
		%GameOverMenu.game_over_label.text = " [wave amp=5.0 freq=5.0 connected=1][center]nobody was left to drive...[/center][/wave]"
		display_game_over()

func show_new_clown_panel(clown_data):
	if new_clown_panel.visible == false:
		new_clown_panel.visible = true
		new_clown_panel.position = clown_panel_position + Vector2(1000, 0)
		%NewClownLabel.text = " [pulse freq=5.0 color=#ffffffCC ease=-2.0]got " + clown_data.clown_name + "!![/pulse]"
		%NewClownSprite.frame = clown_data.sprite_atlas
		%NewClownDesc.text = " [center]" + clown_data.perk_description + "[/center]"
		%NewClownDesc.visible_ratio = 0
		
		#tween in
		var clown_panel_tween = get_tree().create_tween()
		clown_panel_tween.parallel().tween_property(new_clown_panel, "position", clown_panel_position, .5).set_trans(Tween.TRANS_ELASTIC)
		#clown_panel_tween.parallel().tween_property(Engine, "time_scale", 0.1, .5)
		await clown_panel_tween.finished
		
		var clown_desc_tween = get_tree().create_tween()
		clown_desc_tween.tween_property(%NewClownDesc, "visible_ratio", 1, .25)
		
		await get_tree().create_timer(2).timeout
		
		#tween out
		var clown_panel_tween_out = get_tree().create_tween()
		clown_panel_tween_out.parallel().tween_property(new_clown_panel, "position", clown_panel_position + Vector2(1000, 0), .5).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		#clown_panel_tween_out.parallel().tween_property(Engine, "time_scale", 1, .5)
		await clown_panel_tween_out.finished
		
		new_clown_panel.visible = false

func display_game_over():
	Global.record_times.append([total_time, "you."])
	%GameOverMenu.record_times = Global.get_sorted_records()
	
	%GameOverMenu.visible = true
	music.stop()
	get_tree().paused = true

func _set_clownt(value):
	clownt = value
	var shake_rate = (float(clownt) / float(max_clowns)) * 20
	var shake_level = (float(clownt) / float(max_clowns)) * 15
	%ClownterLabel.text = "  [center][shake rate=" + str(shake_rate) + " level=" + str(shake_level) + "]" + str(clownt) + "/" + str(max_clowns) + "[/shake][/center]"

func update_clown_thumbnails():
	for i in range(0, max_clowns):
		#if %PauseMenu.clown_thumb_container.get_children().size() < i:
		if i <= hud_clowns.get_children().size() - 1 and hud_clowns.get_children()[i].queued_free != true:
			%PauseMenu.clown_thumb_container.get_children()[i].setup(hud_clowns.get_children()[i].clown_data.copy())
		else:
			%PauseMenu.clown_thumb_container.get_children()[i].clear()
		i += 1

func jump_hud_car():
	%HUDCarAnimationPlayer.play("jump")
	for clown in hud_clowns.get_children():
		clown.linear_velocity.y -= 1000

func quiet_honk():
	for clown in hud_clowns.get_children():
		clown.quiet_honk.play()
		clown.pulse_sprite()

func eject_random_clown():
	var surplus_clown = hud_clowns.get_children().pick_random()
	remove_clown(surplus_clown)
	Global.discard_clown(surplus_clown.clown_data)
	surplus_clown.area_2d.monitoring = false
	surplus_clown.queued_free = true
	surplus_clown.collision_shape.disabled = true
	surplus_clown.linear_velocity = Vector2(randf_range(-1000, 1000), randf_range(-500, -1500))
	surplus_clown.slip_sound.play()
	var tween = get_tree().create_tween()
	tween.tween_property(surplus_clown.sprite, "scale", Vector2.ZERO, .2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	await tween.finished
	
	if is_instance_valid(surplus_clown):
		surplus_clown.call_deferred("queue_free")

func setup_clown_panel(clown_data, origin):
	clown_panel.setup(clown_data)
	clown_panel.scale = Vector2.ZERO
	clown_panel.visible = true
	#clownlection.visible = false
	clown_panel.position = origin
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.parallel().tween_property(clown_panel, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(clown_panel, "position", Vector2(500, 225), .2).set_trans(Tween.TRANS_ELASTIC)

func _on_clown_panel_visibility_changed():
	%StartButton.visible = clown_panel.visible

func add_time(seconds_added):
	time += seconds_added
	time_added_label.visible = true
	time_added_label.modulate = Color(1,1,1,1)
	time_added_label.scale = Vector2.ZERO
	
	var seconds = fmod(seconds_added,60)
	var minutes = fmod(seconds_added, 3600) / 60
	var str_time_added = "%02d:%02d" % [minutes, seconds]
	
	time_added_label.text = "[center]+"  + str_time_added + "[/center]"
	
	var tween = get_tree().create_tween()
	tween.tween_property(time_added_label, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	#await get_tree().create_timer(1).timeout
	tween.tween_property(time_added_label, "modulate", Color(1,1,1,0), 2)
	await tween.finished
