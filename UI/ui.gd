class_name UI
extends CanvasLayer

const HUD_CLOWN = preload("res://Entities/Clowns/hud_clown.tscn")
const CLOWN = preload("res://Entities/Clowns/clown.tscn")

@export var player : Player
@export var timer : HBoxContainer
@export var lap_handler : LapHandler
@export var music : MusicHandler

@onready var pause_menu: Control = %PauseMenu
@onready var game_over_menu: Control = %GameOverMenu
@onready var new_clown_panel : Control = %NewClownPanel
@onready var clownlection_container : Control = %ClownlectionContainer
@onready var clownlection : Control = %Clownlection
@onready var clownlection_label: RichTextLabel = %ClownlectionLabel
@onready var clown_panel : Control = %ClownPanel
@onready var clownter_label: RichTextLabel = %ClownterLabel
@onready var speed_lines: ColorRect = %SpeedLines
@onready var fade : ColorRect = %Fade
@onready var hud_car: TextureRect = %HUDCar
@onready var ready_animation_player: AnimationPlayer = %ReadyAnimationPlayer
@onready var start_button: default_button = %StartButton
@onready var ready_sound: AudioStreamPlayer = %ReadySound

var clownt = 0 : set = _set_clownt
var max_clowns = 10

func _ready() -> void:
	#connecting signals
	player.on_jump.connect(hud_car.jump)
	player.on_jump.connect(hud_car.quiet_honk)
	player.on_land.connect(hud_car.quiet_honk)
	for clown_thumb in clownlection.grid_container.get_children():
		clown_thumb.clown_panel_clicked.connect(clown_panel.setup)
	await fade.fade_in()
	for lap in lap_handler.laps:
		lap.on_cleared.connect(timer.add_time.bind(lap.time_extension + lap.time_bonus))
	
	#wait for player to select a clown
	get_tree().paused = true
	await start_button.button_up
	
	#start the "ready" animation
	hide_clownlection()
	ready_animation_player.play("ready")
	ready_sound.play()
	await ready_animation_player.animation_finished
	
	#start the game
	get_tree().paused = false
	clownlection_container.visible = false
	var clown_data = clown_panel.clown_data.copy()
	add_clown(clown_data)
	music.play_next_song()

func _process(_delta : float) -> void:
	if timer.time >= 0:
		hud_car.scale.x = player.sprite.scale.x
		hud_car.scale.y = player.sprite.scale.y
		speed_lines.material.set("shader_parameter/line_density", clampf((Vector2(player.linear_velocity.x, player.linear_velocity.z).length() / (player.acceleration * 1.25)), 0, .5))
		if Input.is_action_just_pressed("eject"):
			eject_random_clown()
	else:
		display_game_over()

func add_clown(clown_data : ClownData) -> void:
	clownt += 1
	
	if clownt > max_clowns:
		eject_random_clown()
	
	Global.meet_clown(clown_data)
	
	var hud_clown = HUD_CLOWN.instantiate()
	hud_car.clowns.add_child(hud_clown)
	hud_clown.clown_data = clown_data.copy()
	hud_clown.car = hud_car
	hud_clown.setup()
	hud_clown.honk.stream = clown_data.honk
	hud_clown.quiet_honk.stream = clown_data.honk
	hud_clown.global_position = hud_car.global_position + hud_car.size / 2
	hud_clown.ui = self
	
	Perks.call_perk(clown_data.perk_name, true)
	
	if clownt <= max_clowns:
		pause_menu.clown_thumb_container.update_clown_thumbs(hud_car.clowns.get_children())
	
	if clownt > 1:
		new_clown_panel.show_new_clown_panel(clown_data)

func remove_clown(clown : HUDClown) -> void:
	clownt -= 1
	await clown.tree_exited
	pause_menu.clown_thumb_container.update_clown_thumbs(hud_car.clowns.get_children())
	Perks.call_perk(clown.clown_data.copy().perk_name, false)
	if clownt <= 0:
		game_over_menu.game_over_label.text = " [wave amp=5.0 freq=5.0 connected=1][center]nobody was left to drive...[/center][/wave]"
		display_game_over()

func display_game_over() -> void:
	Global.record_times.append([timer.total_time, "you."])
	game_over_menu.record_times = Global.get_sorted_records()
	
	game_over_menu.visible = true
	music.stop()
	get_tree().paused = true

func _set_clownt(value : int) -> void:
	clownt = value
	var shake_rate = (float(clownt) / float(max_clowns)) * 20
	var shake_level = (float(clownt) / float(max_clowns)) * 15
	clownter_label.text = "  [center][shake rate=" + str(shake_rate) + " level=" + str(shake_level) + "]" + str(clownt) + "/" + str(max_clowns) + "[/shake][/center]"

func eject_random_clown() -> void:
	var surplus_clown = hud_car.clowns.get_children().pick_random()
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

func hide_clownlection() -> void:
	clownlection.grid_container.visible = false
	clown_panel.visible = false
	clownlection_label.visible = false
	start_button.visible = false

func _on_clown_panel_visibility_changed() -> void:
	start_button.visible = clown_panel.visible
