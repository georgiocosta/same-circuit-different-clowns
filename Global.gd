extends Node

var dragging = false

var player

const CLOWN = preload("res://Entities/Clowns/clown.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	player = get_tree().get_first_node_in_group("player")

func discard_clown(clown_data):
	var clown = CLOWN.instantiate()
	clown.clown_data = clown_data
	player.get_parent().add_child(clown)
	clown.global_position = player.global_position + Vector3(3, 0, 3)
