extends RigidBody3D

@export var camera : Camera3D

#onready vars
@onready var pivot = $Pivot
@onready var sprite = %Sprite3D
@onready var animation_player = %AnimationPlayer

#car properties
var acceleration = 35.0 / 2
var steering = 18.0
var steer_speed = .01
var steer_turn_limit = 0.75
var jump_force = 2000.0
var squash_speed = 5.0
var brake_force = 0.975

var max_jumps = 0
var jumps = max_jumps

#input variables
var steer_direction = 0.0
var drive_direction = 0.0

signal on_jump

func _ready():
	pass

func _process(delta):
	steer_direction = Input.get_axis("right", "left")
	drive_direction = Input.get_axis("accelerate", "reverse")
	
	#steer the opposite way in reverse
	if drive_direction > 0:
		steer_direction *= -1
		
	%GroundRay.global_position = global_position
	
func _physics_process(delta):
	brake(delta)
	accelerate(drive_direction, delta)
	steer(steer_direction)
	jump()
	update_sprite(delta)

func accelerate(drive_direction, delta):
	apply_central_force(pivot.global_basis.z * drive_direction * acceleration)
	%MotorSound.volume_db = lerp(%MotorSound.volume_db, -30 + clampf(abs(drive_direction) * linear_velocity.length() * 5, 0, 20), delta)
	%MotorSound.pitch_scale = lerp(%MotorSound.pitch_scale, clampf(linear_velocity.length() * 10 / acceleration, .5, 1.5),delta)

func brake(delta):
	if Input.is_action_pressed("brake"):
		linear_velocity *= brake_force

func steer(steer_direction):
	#print(linear_velocity.length() / acceleration)
	pivot.rotation.y += steer_direction * steer_speed * (linear_velocity.length() / acceleration)
	#print(steer_direction)
	if steer_direction:
		await get_tree().create_timer(0.2).timeout
		animation_player.play("turn")
		if steer_direction < 0:
			sprite.flip_h = true
		else:
			sprite.flip_h = false
	else:
		await get_tree().create_timer(0.2).timeout
		animation_player.play("idle")

func jump():
	if Input.is_action_just_pressed("jump") and (%GroundRay.is_colliding() or jumps > 0):
		jumps -= 1
		apply_central_force(%GroundRay.get_collision_normal() * jump_force)
		[%Boing1, %Boing2].pick_random().play()
		on_jump.emit()

func update_sprite(delta):
	#if %GroundRay.is_colliding():
	#	sprite.global_basis.y = %GroundRay.get_collision_normal()
	sprite.global_position = global_position
	
	if !%GroundRay.is_colliding():
		sprite.scale.x = lerp(sprite.scale.x, 1 / clampf(abs(linear_velocity.y), .8, 1.5), delta * squash_speed)
		sprite.scale.y = lerp(sprite.scale.y, 1 * clampf(abs(linear_velocity.y), .8, 1.5), delta * squash_speed)
	else:
		jumps = max_jumps
		#sprite.global_basis.y = %GroundRay.get_collision_normal()
		#sprite.basis = Basis(Quaternion(sprite.basis.y, %GroundRay.get_collision_normal()) * sprite.basis.get_rotation_quaternion())
		
		#sprite.basis.y = %GroundRay.get_collision_normal()
		#sprite.basis.x = -sprite.basis.z.cross(%GroundRay.get_collision_normal())
		#sprite.basis.z = pivot.basis.z
		#sprite.basis = sprite.basis.orthonormalized()
		
		sprite.scale.x = lerp(sprite.scale.x, 1.0, delta * squash_speed)
		sprite.scale.y = lerp(sprite.scale.y, 1.0, delta * squash_speed)
