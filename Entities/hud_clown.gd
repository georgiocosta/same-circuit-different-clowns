extends RigidBody2D

@onready var sprite = %Sprite2D

var dragging = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if dragging:
		global_position = get_global_mouse_position()

func _on_tree_entered():
	%Sprite2D.scale = Vector2.ZERO
	var tween = get_tree().create_tween()
	tween.tween_property(%Sprite2D, "scale", Vector2.ONE, 1).set_trans(Tween.TRANS_ELASTIC)

func _on_area_2d_input_event(viewport, event, shape_idx):
	#mouse click
	if event is InputEventMouseButton and event.button_mask == 1:
		%Honk.play()
	#mouse drag
	elif event is InputEventMouseMotion and event.button_mask == 1 and !Global.dragging:
		dragging = true
		Global.dragging = true
		freeze = true
		%CollisionShape2D.disabled = true
		global_position = event.global_position
	elif event is InputEventMouseButton and event.button_mask == 0 and dragging:
		dragging = false
		Global.dragging = false
		freeze = false
		%CollisionShape2D.disabled = false
