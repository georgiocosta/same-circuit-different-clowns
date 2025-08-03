extends Camera3D

@export var offset : Vector3
@export var player : RigidBody3D

@onready var camera_3d = $Camera3D

var follow_speed = 15
var turn_follow_speed = 15

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	global_position = global_position.lerp(player.global_position + (offset.x * player.pivot.global_basis.x) + (offset.y * player.pivot.global_basis.y) + (offset.z * player.pivot.global_basis.z * clampf(abs(player.drive_force.length()) * .005, 1, 1)), delta * follow_speed)
	#global_position = global_position.move_toward(player.global_position + (offset.x * player.pivot.global_basis.x) + (offset.y * player.pivot.global_basis.y) + (offset.z * player.pivot.global_basis.z * clampf(abs(player.drive_force.length()) * .005, 1, 1)), delta * follow_speed)
	#global_position = player.global_position + (offset.x * player.pivot.global_basis.x) + (offset.y * player.pivot.global_basis.y) + (offset.z * player.pivot.global_basis.z)
	global_basis.x = global_basis.x.lerp(player.pivot.global_basis.x, delta * turn_follow_speed)
	#global_basis.x = player.pivot.global_basis.x
