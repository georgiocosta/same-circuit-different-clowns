extends Node

var laps

var clown_queue

const CLOWN = preload("res://Entities/Clowns/clown.tscn")

func _ready():
	init_clown_queue()
	laps = get_children()
	laps[0].is_active = true
	send_in_the_clowns(laps.back())
	for lap in laps:
		lap.on_cleared.connect(switch_laps)

func switch_laps():
	var i = 0
	for lap in laps:
		if lap.time_extension > 5:
			lap.time_extension -= 5
		
		if lap.is_active:
			lap.is_active = false
			laps.remove_at(i)
			laps.push_back(lap)
			send_in_the_clowns(lap)
		i += 1
	laps[0].is_active = true

func send_in_the_clowns(lap):
	for clown in lap.clowns.get_children():
		clown.call_deferred("queue_free")
	
	for clown_spawn in lap.clown_spawns:
		if clown_queue.size() <= 0:
			init_clown_queue()
		var clown = CLOWN.instantiate()
		lap.clowns.add_child(clown)
		#for debug purposes
		#var clown_data = ClownDB.clowns[1]
		var clown_data = clown_queue.pop_front()
		clown.clown_data = clown_data.copy()
		#clown.connect()
		clown.global_position = clown_spawn.global_position + Global.random_direction() * 12.5

func init_clown_queue():
	clown_queue = ClownDB.clowns.duplicate()
	clown_queue.shuffle()
