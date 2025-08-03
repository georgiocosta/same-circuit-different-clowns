extends Node

signal _lap_time_bonus(call)
signal _extra_jump(call)
signal _friction_down(call)
signal _speed_up(call)
signal _mute(call)
signal _keep_jumping(call)
signal _horse(call)
signal _double_weight(call)
signal _speed_down(call)
signal _steer_speed_up(call)
signal _less_jump(call)
signal _steer_speed_down(call)
signal _flip_driving(call)

signal _weight_down(call)
signal _flip_steering(call)

func call_perk(perk, call):
	var callable = Callable(self, perk)
	callable.call(call)
	
#001 - extra 15 sec per lap
func lap_time_bonus(call):
	_lap_time_bonus.emit(call)
	#print("lap_time_bonus")
	
#002 - player gets an extra jump
func extra_jump(call):
	_extra_jump.emit(call)
	#print("extra jump")

#003 - halves player friction
func friction_down(call):
	_friction_down.emit(call)
	#print("friction down")

#004 - does nothing
func nothing(call):
	pass

#005 - 10% extra speed
func speed_up(call):
	_speed_up.emit(call)

#006 - mute all sound
func mute(call):
	_mute.emit(call)

#007 - can't stop jumping
func keep_jumping(call):
	_keep_jumping.emit(call)

#008 - horse
func horse(call):
	_horse.emit(call)

#009 - double weight
func double_weight(call):
	_double_weight.emit(call)

#010 - 10% less speed
func speed_down(call):
	_speed_down.emit(call)

#011 - steering speed up
func steer_speed_up(call):
	_steer_speed_up.emit(call)

#012 - one less jump
func less_jump(call):
	_less_jump.emit(call)
	
#013 - steering speed down
func steer_speed_down(call):
	_steer_speed_down.emit(call)

#014 - Jester 4
#015 - Jester 5

#016 - flip driving
func flip_driving(call):
	_flip_driving.emit(call)

#021 - weight down
func weight_down(call):
	_weight_down.emit(call)

#022 - flip steering
func flip_steering(call):
	_flip_steering.emit(call)
