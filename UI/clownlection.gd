extends Control

@onready var grid_container = $GridContainer
@onready var color_rect = $ColorRect

# Called when the node enters the scene tree for the first time.
func _ready():
	var clowns = grid_container.get_children()
	
	var i = 0
	#for clown in ClownDB.clowns:
	for clown in Global.clowns_met:
		clowns[i].setup(clown.copy())
		i += 1
