extends Node3D

var time_extension = 50

func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		get_tree().get_first_node_in_group("ui").time += time_extension
