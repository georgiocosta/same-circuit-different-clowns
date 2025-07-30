extends Camera3D

@export var offset : Vector3
@export var player : RigidBody3D

@onready var camera_3d = $Camera3D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	global_position = player.global_position + (offset.x * player.pivot.global_basis.x) + (offset.y * player.pivot.global_basis.y) + (offset.z * player.pivot.global_basis.z)
