extends RigidBody3D

var acceleration = 6.0
var steering = 18.0
var steer_speed = 0.001
var steer_turn_limit = 0.45

@export var camera : Camera3D

@onready var pivot = $Pivot

func _ready():
	pass

func _process(delta):
	var steer_direction = Input.get_axis("right", "left")
	var drive_direction = Input.get_axis("accelerate", "reverse")
	
	accelerate(drive_direction)
	steer(steer_direction)

func accelerate(drive_direction):
		apply_force(pivot.global_basis.z * drive_direction * acceleration)

func steer(steer_direction):
	pivot.rotation.y += steer_direction * steer_speed * (linear_velocity.length() / acceleration)
