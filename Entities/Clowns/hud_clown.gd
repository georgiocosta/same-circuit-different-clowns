#hud_clowns act as a visual representation of the player's inventory of clowns
#they can be clicked and dragged outside of the hud_car to dispose of them

class_name HUDClown
extends RigidBody2D

@onready var sprite : Sprite2D = %Sprite2D
@onready var honk : AudioStreamPlayer = %Honk
@onready var quiet_honk : AudioStreamPlayer = %QuietHonk
@onready var area_2d : Area2D = %Area2D
@onready var collision_shape : CollisionShape2D = %CollisionShape2D
@onready var slip_sound : AudioStreamPlayer = %SlipSound

var clown_data : ClownData
var car : TextureRect

var dragging : bool : set = _set_dragging
var focus : bool = false
var queued_free : bool = false

var ui : CanvasLayer

func _ready() -> void:
	dragging = false
	sprite.scale = Vector2.ZERO
	var tween = get_tree().create_tween()
	tween.tween_property(sprite, "scale", Vector2.ONE, 1).set_trans(Tween.TRANS_ELASTIC)

func setup() -> void:
	sprite.frame = clown_data.sprite_atlas

func _process(_delta : float) -> void:
	if dragging:
		global_position = get_global_mouse_position()
		
	if Input.is_action_just_pressed("pause"):
		dragging = false
		
	if !queued_free and !dragging and (global_position.y > 1000 or global_position.y < 50):
		var car_size = car.size / 4
		global_position = car.global_position + car.size / 2 + Vector2(randf_range(-car_size.x, car_size.x), randf_range(-car_size.y, car_size.y))

func _on_area_2d_input_event(_viewport : Node, event : InputEvent, _shape_idx : int) -> void:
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
		quiet_honk.play()
		pulse_sprite()

func _set_dragging(is_dragging : bool) -> void:
	#print("dragging: " + str(is_dragging))
	dragging = is_dragging
	Global.dragging = dragging
	freeze = dragging
	collision_shape.disabled = dragging

func check_in_car() -> void:
	for area in area_2d.get_overlapping_areas():
		#print(area.name)
		if area.is_in_group("hud_car"):
			#print("hud car found")
			return
	queued_free = true
	ui.remove_clown(self)
	Global.discard_clown(clown_data)
	if honk.playing:
		await honk.finished
	call_deferred("queue_free")

func pulse_sprite() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(sprite, "scale", Vector2.ONE * 0.95, .05).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1.05, .1).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(sprite, "scale", Vector2.ONE * 1, .05).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished

func _on_area_2d_mouse_exited() -> void:
	focus = false
