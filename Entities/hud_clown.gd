extends RigidBody2D

@onready var sprite = %Sprite2D
@onready var honk = %Honk

var dragging : set = _set_dragging

var ui

# Called when the node enters the scene tree for the first time.
func _ready():
	dragging = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if dragging:
		global_position = get_global_mouse_position()
		
	if Input.is_action_just_pressed("pause"):
		dragging = false

func _on_tree_entered():
	%Sprite2D.scale = Vector2.ZERO
	var tween = get_tree().create_tween()
	tween.tween_property(%Sprite2D, "scale", Vector2.ONE, 1).set_trans(Tween.TRANS_ELASTIC)

func _on_area_2d_input_event(viewport, event, shape_idx):
	#mouse drag
	if event is InputEventMouseMotion and event.button_mask == 1 and !Global.dragging:
		%Honk.play()
		dragging = true
		global_position = event.global_position
	elif event is InputEventMouseButton and event.button_mask == 0 and dragging:
		dragging = false
		check_in_car()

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
	ui.remove_clown(self)
	queue_free()
