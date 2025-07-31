extends RigidBody3D

#onready vars
@onready var pivot = $Pivot
@onready var sprite = %Sprite3D

#car properties
var acceleration = 35.0
var steering = 18.0
var steer_speed = .05
var steer_turn_limit = 0.75

#input variables
var steer_direction = 0.0
var drive_direction = 0.0

@export var camera : Camera3D

func _ready():
	pass

func _process(delta):
	steer_direction = Input.get_axis("right", "left")
	drive_direction = Input.get_axis("accelerate", "reverse")
	
	#steer the opposite way in reverse
	if drive_direction > 0:
		steer_direction *= -1
	
func _physics_process(delta):
	accelerate(drive_direction)
	steer(steer_direction)
	update_sprite()

func accelerate(drive_direction):
	apply_central_force(pivot.global_basis.z * drive_direction * acceleration)

func steer(steer_direction):
	pivot.rotation.y += steer_direction * steer_speed * (linear_velocity.length() / acceleration)

func update_sprite():
	#if %GroundRay.is_colliding():
	#	sprite.global_basis.y = %GroundRay.get_collision_normal()
		
	sprite.global_position = global_position
