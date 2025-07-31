class_name AnimationComponent
extends Node

@export var from_center : bool = true
@export var hover_scale : Vector2 = Vector2.ONE
@export var time : float = 0.1
@export var transition_type : Tween.TransitionType
@export var tween_pause_mode : Tween.TweenPauseMode

var target : Control
var default_scale : Vector2

# Called when the node enters the scene tree for the first time.
func _ready():
	target = get_parent()
	print(target.name)
	#call_deferred("setup")
	connect_signals()

func connect_signals():
	target.resized.connect(setup)
	target.mouse_entered.connect(on_hover)
	target.mouse_exited.connect(on_hover_end)

func setup():
	if from_center:
		target.pivot_offset = target.size / 2
	default_scale = target.scale

func on_hover() -> void:
	#print("on hover")
	add_tween("scale", hover_scale, time)
	
func on_hover_end() -> void:
	#print("on hover end")
	add_tween("scale", default_scale, time)

func add_tween(property : String, value, seconds : float) -> void:
	if get_tree():
		var tween = get_tree().create_tween()
		tween.set_pause_mode(tween_pause_mode)
		tween.tween_property(target, property, value, seconds).set_trans(transition_type)
