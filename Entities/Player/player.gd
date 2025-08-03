extends RigidBody3D

@export var camera : Camera3D

#onready vars
@onready var pivot = $Pivot
@onready var sprite = %Sprite3D
@onready var animation_player = %AnimationPlayer
@onready var dust_particles = %CPUParticles3D
@onready var sprite_joint = %SpriteJoint

const SPEED_THRESHOLD = 100

#car properties
var acceleration = 35.0
var steering = 0
var steer_speed = .02
var steer_acceleration = .004
var jump_force = 2000.0
var squash_speed = 5.0
var brake_force = 0.975
var offroad_speed = .25

#input variables
var steer_direction = 0.0
var drive_direction = 0.0
var drive_force = 0.0

var is_grounded = true
var is_off_road = false

var shake_amount = 0
const TURN_SHAKE_AMOUNT = 0.01
var is_shaking = false

var last_track_position

#perk-based properties
var max_jumps = 1
var jumps = max_jumps
var speed_mult = 1
var weight = 1
var keep_jumping = false
var steer_speed_modifier = 1
@onready var horse_sprite = %HorseSprite
var steer_flip = 1
var driving_flip = 1

signal on_jump
signal on_land

func _ready():
	last_track_position = global_position

func _process(delta):
	steer_direction = Input.get_axis("right", "left") * steer_flip
	drive_direction = Input.get_axis("accelerate", "reverse") * driving_flip
	
	#steer the opposite way in reverse
	if drive_direction > 0:
		steer_direction *= -1
		
	#%GroundRay.global_position = global_position
	pivot.global_position = pivot.global_position.move_toward(global_position + Vector3(0, -0.166, 0), delta * 100)

func _physics_process(delta):
	brake(delta)
	accelerate(drive_direction, delta)
	steer(steer_direction, delta)
	jump()
	update_sprite(delta)
	
	if linear_velocity.length() > SPEED_THRESHOLD:
		linear_velocity /= SPEED_THRESHOLD
		global_position = last_track_position

func accelerate(drive_direction, delta):
	drive_force = pivot.global_basis.z * drive_direction * acceleration * speed_mult
	if is_off_road:
		drive_force *= offroad_speed
	apply_central_force(drive_force)
	#print(linear_velocity.length())
	%MotorSound.volume_db = lerp(%MotorSound.volume_db, -50 + clampf(abs(drive_direction) * linear_velocity.length() * 3.75, 0, 15), delta)
	%MotorSound.pitch_scale = lerp(%MotorSound.pitch_scale, clampf(Vector2(linear_velocity.x, linear_velocity.z).length() * 5 / acceleration, .5, 2),delta)

func brake(delta):
	if Input.is_action_just_pressed("brake"):
		%BrakeSound.play()
		shake(1.89, .05)
	if Input.is_action_pressed("brake"):
		linear_velocity *= brake_force
	else:
		%BrakeSound.stop()
		if shake_amount != TURN_SHAKE_AMOUNT:
			is_shaking = false

func steer(steer_direction, delta):
	#print(linear_velocity.length() / acceleration)
	#pivot.rotation.y += steer_direction * steer_speed * (linear_velocity.length() / acceleration)
	#print(steer_direction)
	if steer_direction:
		steering = move_toward(steering, steer_direction * steer_speed, (steer_acceleration * steer_speed_modifier) * delta)
		#await get_tree().create_timer(0.4).timeout
		if abs(steering) > (steer_speed * .25):
			is_shaking = true
			shake_amount = TURN_SHAKE_AMOUNT
			animation_player.play("turn_hard")
		elif abs(steering) > (steer_speed * .025):
			animation_player.play("turn")
			if steer_direction < 0:
				sprite.flip_h = true
				horse_sprite.flip_h = true
			else:
				sprite.flip_h = false
				horse_sprite.flip_h = false
	else:
		steering = 0
		#await get_tree().create_timer(0.4).timeout
		animation_player.play("idle")
		if !Input.is_action_pressed("brake"):
			is_shaking = false
	pivot.rotation.y += steering
	apply_central_force(-pivot.global_basis.x * steering * 500)
	#print(pivot.rotation.y)

func jump():
	#print(jumps)
	if (Input.is_action_just_pressed("jump") or keep_jumping) and jumps > 0:
		%GroundRay.enabled = false
		jumps -= 1
		%JumpCooldownTimer.start()
		apply_central_force(%GroundRay.get_collision_normal() * jump_force / clampf(weight, .1, 1))
		[%Boing1, %Boing2].pick_random().play()
		on_jump.emit()

func update_sprite(delta):
	#if %GroundRay.is_colliding():
	#	sprite.global_basis.y = %GroundRay.get_collision_normal()
	sprite_joint.global_position = global_position + Vector3(0, -.25, 0)
	
	if is_shaking:
		sprite_joint.global_position += Vector3(randf_range(-1, 1) * shake_amount, randf_range(-1, 1) * shake_amount, 0)
		dust_particles.emitting = true
	else:
		dust_particles.emitting = false
	
	if !%GroundRay.is_colliding():
		is_grounded = false
		sprite_joint.scale.x = lerp(sprite_joint.scale.x, 1 / clampf(abs(linear_velocity.y), .8, 1.5), delta * squash_speed)
		sprite_joint.scale.y = lerp(sprite_joint.scale.y, 1 * clampf(abs(linear_velocity.y), .8, 1.5), delta * squash_speed)
	else:
		if !is_grounded:
			on_land.emit()
			%LandParticles.emitting = true
		jumps = max_jumps
		is_grounded = true
		
		if %GroundRay.get_collider().is_in_group("offroad"):
			if !is_off_road:
				#print("off road")
				linear_velocity.x *= offroad_speed
				linear_velocity.z *= offroad_speed
				angular_velocity = Vector3.ZERO
			is_off_road = true
		else:
			is_off_road = false
			last_track_position = global_position
		#sprite.global_basis.y = %GroundRay.get_collision_normal()
		#sprite.basis = Basis(Quaternion(sprite.basis.y, %GroundRay.get_collision_normal()) * sprite.basis.get_rotation_quaternion())
		
		#sprite.basis.y = %GroundRay.get_collision_normal()
		sprite_joint.global_basis.x = -pivot.basis.z.cross(%GroundRay.get_collision_normal())
		sprite_joint.global_basis = sprite_joint.global_basis.orthonormalized()
		
		sprite_joint.scale.x = lerp(sprite_joint.scale.x, 1.0, delta * squash_speed)
		sprite_joint.scale.y = lerp(sprite_joint.scale.y, 1.0, delta * squash_speed)
		
	if %ShadowRay.is_colliding():
		%ShadowSprite.global_position.y = %ShadowRay.get_collision_point().y + .1

func shake(time : float, amount : float):
	shake_amount = amount
	is_shaking = true
	await get_tree().create_timer(time).timeout
	is_shaking = false


func _on_area_3d_area_exited(area):
	if area.is_in_group("track_area"):
		global_position = last_track_position


func _on_jump_cooldown_timer_timeout():
	%GroundRay.enabled = true
