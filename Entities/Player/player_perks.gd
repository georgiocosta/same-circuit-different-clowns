extends Node

@export var player : RigidBody3D

func _ready() -> void:
	Perks.on_perk.connect(_on_perk)

func _on_perk(perk_name : String, do_call : bool) -> void:
	match perk_name:
		"extra_jump":
			if do_call:
				player.max_jumps += 1
			else:
				player.max_jumps -= 1
		"friction_down":
			if do_call:
				player.linear_damp *= .95
			else:
				player.linear_damp /= .95
		"speed_up":
			if do_call:
				player.speed_mult += .1
			else:
				player.speed_mult -= .1
		"speed_down":
			if do_call:
				player.speed_mult -= .1
			else:
				player.speed_mult += .1
		"double_weight":
			if do_call:
				player.weight += 1
			else:
				player.weight -= 1
		"mute":
			AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), do_call)
		"keep_jumping":
			player.keep_jumping = do_call
		"steer_speed_up":
			if do_call:
				player.steer_speed_modifier += 1
			else:
				player.steer_speed_modifier -= 1
		"less_jump":
			if do_call and player.max_jumps > 0:
				player.max_jumps -= 1
			else:
				player.max_jumps += 1
		"horse":
			player.sprite.car_sprite.visible = !do_call
			player.sprite.horse_sprite.visible = do_call
		"steer_speed_down":
			if do_call:
				player.steer_speed_modifier -= .1
			else:
				player.steer_speed_modifier += .1
		"weight_down":
			if do_call:
				player.weight -= .25
			else:
				player.weight += .25
		"flip_steering":
			player.steer_flip *= -1
		"flip_driving":
			player.driving_flip *= -1
