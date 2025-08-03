extends Node

@export var player : RigidBody3D

func _ready():
	Perks._extra_jump.connect(extra_jump)
	Perks._friction_down.connect(friction_down)
	Perks._speed_up.connect(speed_up)
	Perks._speed_down.connect(speed_down)
	Perks._double_weight.connect(double_weight)
	Perks._mute.connect(mute)
	Perks._keep_jumping.connect(keep_jumping)
	Perks._steer_speed_up.connect(steer_speed_up)
	Perks._less_jump.connect(less_jump)
	Perks._horse.connect(horse)
	Perks._steer_speed_down.connect(steer_speed_down)
	Perks._weight_down.connect(weight_down)
	Perks._flip_steering.connect(flip_steering)
	Perks._flip_driving.connect(flip_driving)

func extra_jump(call):
	if call:
		player.max_jumps += 1
	else:
		player.max_jumps -= 1

func friction_down(call):
	if call:
		player.linear_damp *= .95
	else:
		player.linear_damp /= .95

func speed_up(call):
	if call:
		player.speed_mult += .1
	else:
		player.speed_mult -= .1

func speed_down(call):
	if call:
		player.speed_mult -= .1
	else:
		player.speed_mult += .1

func double_weight(call):
	if call:
		player.weight += 1
	else:
		player.weight -= 1

func mute(call):
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), call)

func keep_jumping(call):
	player.keep_jumping = call
	
func steer_speed_up(call):
	if call:
		player.steer_speed_modifier += 1
	else:
		player.steer_speed_modifier -= 1

func less_jump(call):
	if call and player.max_jumps > 0:
		player.max_jumps -= 1
	else:
		player.max_jumps += 1

func horse(call):
	player.sprite.visible = !call
	player.horse_sprite.visible = call

func steer_speed_down(call):
	if call:
		player.steer_speed_modifier -= .1
	else:
		player.steer_speed_modifier += .1

func weight_down(call):
	if call:
		player.weight -= .25
	else:
		player.weight += .25

func flip_steering(call):
	player.steer_flip *= -1

func flip_driving(call):
	player.driving_flip *= -1
