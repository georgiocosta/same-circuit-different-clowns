extends Node3D

@export var player : RigidBody3D

@onready var car_sprite : Sprite3D = %CarSprite
@onready var horse_sprite : Sprite3D = %HorseSprite
@onready var shadow_sprite: Sprite3D = %ShadowSprite

var squash_speed : float = 5.0
var shake_amount : float = 0.0
const TURN_SHAKE_AMOUNT : float = 0.01
var is_shaking : bool = false

func _physics_process(delta: float) -> void:
	update_sprite(delta)

func update_sprite(delta : float) -> void:
	global_position = player.global_position + Vector3(0, -.25, 0)
	
	if is_shaking:
		global_position += Vector3(randf_range(-1, 1) * shake_amount, randf_range(-1, 1) * shake_amount, 0)
	
	if !player.is_grounded:
		scale.x = lerp(scale.x, 1 / clampf(abs(player.linear_velocity.y), .8, 1.5), delta * squash_speed)
		scale.y = lerp(scale.y, 1 * clampf(abs(player.linear_velocity.y), .8, 1.5), delta * squash_speed)
		
		if player.ground_ray.is_colliding():
			global_basis.x = -player.pivot.basis.z.cross(player.ground_ray.get_collision_normal())
			global_basis = global_basis.orthonormalized()
	else:
		scale.x = lerp(scale.x, 1.0, delta * squash_speed)
		scale.y = lerp(scale.y, 1.0, delta * squash_speed)
	
	if player.shadow_ray.is_colliding():
		shadow_sprite.global_position.y = player.shadow_ray.get_collision_point().y + .1

func shake(time : float, amount : float) -> void:
	shake_amount = amount
	is_shaking = true
	await get_tree().create_timer(time).timeout
	is_shaking = false

func flip_h(flip : bool) -> void:
	for child in get_children():
		if child is Sprite3D:
			child.flip_h = flip
