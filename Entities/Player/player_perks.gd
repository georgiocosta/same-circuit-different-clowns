extends Node

@export var player : RigidBody3D

func _ready():
	Perks._extra_jump.connect(extra_jump)
	Perks._friction_down.connect(friction_down)
	Perks._speed_up.connect(speed_up)
	Perks._double_weight.connect(double_weight)

func extra_jump(call):
	if call:
		player.max_jumps += 1
	else:
		player.max_jumps -= 1

func friction_down(call):
	if call:
		player.linear_damp /= 2
	else:
		player.linear_damp *= 2

func speed_up(call):
	if call:
		player.speed_mult += .1
	else:
		player.speed_mult -= .1

func double_weight(call):
	if call:
		player.weight += 1
	else:
		player.weight -= 1
