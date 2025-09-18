class_name Player
extends RigidBody3D

@export var camera : Camera3D

#onready vars
@onready var pivot : Node3D = %Pivot
@onready var animation_player : AnimationPlayer = %AnimationPlayer
@onready var dust_particles : CPUParticles3D = %DustParticles
@onready var sprite : Node3D = %Sprites
@onready var ground_ray: RayCast3D = %GroundRay
@onready var shadow_ray: RayCast3D = %ShadowRay
@onready var jump_cooldown_timer: Timer = %JumpCooldownTimer
@onready var sounds: Node = %Sounds

const SPEED_THRESHOLD = 100

#car properties
var acceleration : float = 35.0
var steering : float = 0.0
var steer_speed : float = .02
var steer_acceleration : float = .004
var jump_force : float = 2000.0
var brake_force : float = 0.975
var offroad_speed : float = .25

#input variables
var steer_direction : float = 0.0
var drive_direction : float = 0.0
var drive_force : Vector3 = Vector3.ZERO

var is_grounded : bool = true
var is_off_road : bool = false

var last_track_position : Vector3

#perk-based properties
var max_jumps : int = 1
var jumps : int = max_jumps
var speed_mult : float = 1.0
var weight : float = 1.0
var keep_jumping : bool = false
var steer_speed_modifier : float = 1.0
var steer_flip : float = 1.0
var driving_flip : float = 1.0

signal on_jump
signal on_land
signal on_drift

func _ready() -> void:
	last_track_position = global_position
	Global.player = self

func _process(delta : float) -> void:
	steer_direction = Input.get_axis("right", "left") * steer_flip
	drive_direction = Input.get_axis("accelerate", "reverse") * driving_flip
	#steer the opposite way in reverse
	if drive_direction > 0:
		steer_direction *= -1
	pivot.global_position = pivot.global_position.move_toward(global_position + Vector3(0, -0.166, 0), delta * 100)

func _physics_process(delta : float) -> void:
	brake()
	accelerate(delta)
	steer(delta)
	check_ground()
	jump()
	
	if linear_velocity.length() > SPEED_THRESHOLD:
		linear_velocity /= SPEED_THRESHOLD
		global_position = last_track_position

func accelerate(delta : float) -> void:
	drive_force = pivot.global_basis.z * drive_direction * acceleration * speed_mult
	if is_off_road:
		drive_force *= offroad_speed
	apply_central_force(drive_force)
	#print(linear_velocity.length())
	sounds.motor_sound.volume_db = lerp(sounds.motor_sound.volume_db, -50 + clampf(abs(drive_direction) * linear_velocity.length() * 3.75, 0, 15), delta)
	sounds.motor_sound.pitch_scale = lerp(sounds.motor_sound.pitch_scale, clampf(Vector2(linear_velocity.x, linear_velocity.z).length() * 5 / acceleration, .5, 2),delta)

func brake() -> void:
	if Input.is_action_just_pressed("brake"):
		sounds.brake_sound.play()
		sprite.shake(1.89, .05)
	if Input.is_action_pressed("brake"):
		linear_velocity *= brake_force
	else:
		sounds.brake_sound.stop()
		if sprite.shake_amount != sprite.TURN_SHAKE_AMOUNT:
			sprite.is_shaking = false

func steer(delta : float) -> void:
	#print(steer_direction)
	if steer_direction:
		steering = move_toward(steering, steer_direction * steer_speed, (steer_acceleration * steer_speed_modifier) * delta)
		if abs(steering) > (steer_speed * .25):
			sprite.is_shaking = true
			sprite.shake_amount = sprite.TURN_SHAKE_AMOUNT
			animation_player.play("turn_hard")
			on_drift.emit(true)
		elif abs(steering) > (steer_speed * .025):
			animation_player.play("turn")
			on_drift.emit(false)
			if steer_direction < 0:
				sprite.flip_h(true)
			else:
				sprite.flip_h(false)
	else:
		steering = 0.0
		animation_player.play("idle")
		on_drift.emit(false)
		if !Input.is_action_pressed("brake"):
			sprite.is_shaking = false
	pivot.rotation.y += steering
	apply_central_force(-pivot.global_basis.x * steering * 500)
	#print(pivot.rotation.y)

func jump() -> void:
	#print(jumps)
	if (Input.is_action_just_pressed("jump") or keep_jumping) and jumps > 0:
		ground_ray.enabled = false
		jumps -= 1
		jump_cooldown_timer.start()
		apply_central_force(ground_ray.get_collision_normal() * jump_force / clampf(weight, .1, 10))
		[sounds.boing_1, sounds.boing_2].pick_random().play()
		on_jump.emit()

func check_ground() -> void:
	if !ground_ray.is_colliding():
		is_grounded = false
	else:
		if !is_grounded:
			on_land.emit()
		jumps = max_jumps
		is_grounded = true
		
		if ground_ray.get_collider().is_in_group("offroad"):
			if !is_off_road:
				#print("off road")
				linear_velocity.x *= offroad_speed
				linear_velocity.z *= offroad_speed
				angular_velocity = Vector3.ZERO
			is_off_road = true
		else:
			is_off_road = false
			last_track_position = global_position

func _on_area_3d_area_exited(area : Area3D) -> void:
	if area.is_in_group("track_area"):
		global_position = last_track_position

func _on_jump_cooldown_timer_timeout() -> void:
	ground_ray.enabled = true
