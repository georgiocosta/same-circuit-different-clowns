extends Node

var laps

func _ready():
	laps = get_children()
	laps[0].is_active = true
	for lap in laps:
		lap.on_cleared.connect(switch_laps)

func switch_laps():
	var i = 0
	for lap in laps:
		if lap.is_active:
			lap.is_active = false
			laps.remove_at(i)
			laps.push_back(lap)
		i += 1
	laps[0].is_active = true
