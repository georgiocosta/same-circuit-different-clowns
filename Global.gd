extends Node

var dragging = false

var player

const CLOWN = preload("res://Entities/Clowns/clown.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	player = get_tree().get_first_node_in_group("player")

func discard_clown(clown_data):
	var clown = CLOWN.instantiate()
	player.get_parent().add_child(clown)
	clown.clown_data = clown_data.copy()
	clown.global_position = player.global_position + random_direction() * 3
	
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
