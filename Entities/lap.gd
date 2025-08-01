extends Node3D

var time_extension = 50

func _ready():
	Perks._lap_time_bonus.connect(lap_time_bonus)

func lap_time_bonus(call):
	if call:
		time_extension += 30
	else:
		time_extension -= 30

func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		get_tree().get_first_node_in_group("ui").time += time_extension
