#clownlection: clown collection
#this is a selectable gallery of all clowns the player has encountered, used for clown selection at the start of the game

extends Control

@onready var grid_container : GridContainer = %GridContainer
@onready var color_rect : ColorRect = %ColorRect

func _ready() -> void:
	var clowns = grid_container.get_children()
	var i = 0
	#For testing:
	for clown in ClownDB.clowns:
	#for clown in Global.clowns_met:
		clowns[i].setup(clown.copy())
		i += 1
