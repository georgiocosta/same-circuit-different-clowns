extends Node3D

@export var clown_spawns : Array[Node3D]
@onready var clowns = $Clowns

var time_extension = 30
var time_bonus = 0

var is_active: set = _set_active

signal on_cleared

func _ready():
	Perks._lap_time_bonus.connect(lap_time_bonus)

func lap_time_bonus(call):
	if call:
		time_bonus += 15
	else:
		time_bonus -= 15

func _set_active(value):
	is_active = value
	if is_active:
		%Sprite3D.modulate = Color(1, .5, 0, 1)
	else:
		%Sprite3D.modulate = Color(1, 1, 1, 1)

func _on_area_3d_body_entered(body):
	if body.is_in_group("player") and is_active:
		get_tree().get_first_node_in_group("ui").add_time(time_extension + time_bonus)
		%LapSound.play()
		on_cleared.emit()
