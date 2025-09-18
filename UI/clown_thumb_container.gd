#a grid of clown_thumbnails used to display all of the player's current clowns
#used in the pause menu

extends GridContainer

func update_clown_thumbs(clowns : Array[Node]) -> void:
	for i in range(get_children().size()):
		if i < clowns.size() and clowns[i].queued_free != true:
			get_children()[i].setup(clowns[i].clown_data.copy())
		else:
			get_children()[i].clear()
		i += 1
