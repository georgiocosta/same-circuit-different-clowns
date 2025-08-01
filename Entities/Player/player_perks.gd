extends Node

@export var player : RigidBody3D

func _ready():
	Perks._extra_jump.connect(extra_jump)

func extra_jump(call):
	if call:
		player.max_jumps += 1
	else:
		player.max_jumps -= 1
