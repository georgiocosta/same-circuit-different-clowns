extends RigidBody2D

@onready var sprite = %Sprite2D
@onready var honk = %Honk
@onready var quiet_honk = %QuietHonk
@onready var area_2d = %Area2D
@onready var collision_shape = %CollisionShape2D
@onready var slip_sound = %SlipSound

var clown_data
var car

var dragging : set = _set_dragging
var focus = false
var queued_free = false

var ui

# Called when the node enters the scene tree for the first time.
func _ready():
	dragging = false

func setup():
	sprite.frame = clown_data.sprite_atlas

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if dragging:
		global_position = get_global_mouse_position()
		
	if Input.is_action_just_pressed("pause"):
		dragging = false
		
	if !queued_free and !dragging and (global_position.y > 1000 or global_position.y < 50):
		var car_size = car.size / 4
		global_position = car.global_position + car.size / 2 + Vector2(randf_range(-car_size.x, car_size.x), randf_range(-car_size.y, car_size.y))

func _on_tree_entered():
	%Sprite2D.scale = Vector2.ZERO
	var tween = get_tree().create_tween()
	tween.tween_property(%Sprite2D, "scale", Vector2.ONE, 1).set_trans(Tween.TRANS_ELASTIC)

func _on_area_2d_input_event(viewport, event, shape_idx):
	#mouse drag
	if event is InputEventMouseMotion and event.button_mask == 1 and !Global.dragging:
		honk.play()
		pulse_sprite()
		dragging = true
		global_position = event.global_position
	elif event is InputEventMouseButton and event.button_mask == 0 and dragging:
		dragging = false
		check_in_car()
	elif event is InputEventMouseMotion and !focus:
		focus = true
		%QuietHonk.play()
		pulse_sprite()

func _set_dragging(is_dragging):
	print("dragging: " + str(is_dragging))
	dragging = is_dragging
	Global.dragging = dragging
	freeze = dragging
	%CollisionShape2D.disabled = dragging

func check_in_car():
	for area in %Area2D.get_overlapping_areas():
		print(area.name)
		if area.is_in_group("hud_car"):
			print("hud car found")
			return
	queued_free = true
	ui.remove_clown(self)
	Global.discard_clown(clown_data)
	if honk.playing:
		await honk.finished
	queue_free()

func pulse_sprite():
	var tween = get_tree().create_tween()
	tween.tween_property(sprite, "scale", Vector2.ONE * 0.95, .05).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1.05, .1).set_trans(Tween.TRANS_ELASTIC)
	#tween.tween_interval(.1)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1, .05).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished

func _on_area_2d_mouse_exited():
	focus = false
