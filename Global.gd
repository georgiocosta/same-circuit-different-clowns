extends Node

var dragging = false

var record_times = [[20, "dlc"], [30, "elc"], [5, "flc"], [40, "glc"]]

var clowns_met

const CLOWN = preload("res://Entities/Clowns/clown.tscn")

func _ready():
	clowns_met = [ClownDB.clowns[0]]

func discard_clown(clown_data):
	var player = get_tree().get_first_node_in_group("player")
	var lap_handler = get_tree().get_first_node_in_group("lap_handler")
	var clown = CLOWN.instantiate()
	lap_handler.laps.back().clowns.add_child(clown)
	#player.get_parent().add_child(clown)
	clown.clown_data = clown_data.copy()
	clown.global_position = player.global_position + random_direction() * 3
	clown.pickup_area.monitoring = false
	
	clown.sprite.scale = Vector3.ZERO
	clown.sprite.global_position = player.global_position
	
	var tween = get_tree().create_tween()
	tween.parallel().tween_property(clown.sprite, "global_position", clown.global_position, .5).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(clown.sprite, "scale", Vector3.ONE, .5).set_trans(Tween.TRANS_CUBIC)
	await tween.finished
	#clown.setup()

func random_direction():
	var x = randf_range(-1, 1)
	var z = randf_range(-1, 1)
	
	return Vector3(x, 0, z).normalized()

func get_sorted_records():
	record_times.sort_custom(func(a, b): return a[0] > b[0])
	if record_times.size() >= 5:
		record_times = record_times.slice(0, 5)
	#print(sorted_records)
	return record_times

func meet_clown(new_clown):
	for clown in clowns_met:
		if clown.sprite_atlas == new_clown.sprite_atlas:
			return
	clowns_met.append(new_clown.copy())
