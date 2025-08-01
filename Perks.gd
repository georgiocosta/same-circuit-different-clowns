extends Node

signal _lap_time_bonus(call)
signal _extra_jump(call)

func call_perk(perk, call):
	var callable = Callable(self, perk)
	callable.call(call)
	
#001 - extra 30 sec per lap
func lap_time_bonus(call):
	_lap_time_bonus.emit(call)
	print("lap_time_bonus")
	
#002 - player gets an extra jump
func extra_jump(call):
	_extra_jump.emit(call)
	print("extra jump")
