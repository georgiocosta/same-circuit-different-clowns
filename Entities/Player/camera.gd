extends Camera3D

@export var offset : Vector3
@export var player : Player

var follow_speed : float = 15
var turn_follow_speed : float = 15

func _physics_process(delta : float) -> void:
	global_position = global_position.lerp(player.global_position + (offset.x * player.pivot.global_basis.x) + (offset.y * player.pivot.global_basis.y) + (offset.z * player.pivot.global_basis.z * clampf(abs(player.drive_force.length()) * .005, 1, 1)), delta * follow_speed)
	global_basis.x = global_basis.x.lerp(player.pivot.global_basis.x, delta * turn_follow_speed)
