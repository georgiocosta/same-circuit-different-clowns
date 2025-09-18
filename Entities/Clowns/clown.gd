#clowns are effectively items
#each has a unique perk - see Perk.gd

extends CharacterBody3D

var gravity : float = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var sprite : Sprite3D = %Sprite3D
@onready var honk : AudioStreamPlayer3D = %Honk
@onready var pickup_area : Area3D = %PickupArea
@onready var collision_shape : CollisionShape3D = %CollisionShape3D
@onready var shadow : Sprite3D = %Shadow

#clown properties
var clown_data : set = setup
var clown_name : String
var sprite_atlas : int

var is_active : bool = true
var ui

func _ready() -> void:
	clown_data = ClownDB.clowns[0]
	ui = get_tree().get_first_node_in_group("ui")

func setup(_clown_data : ClownData) -> void:
	clown_data = _clown_data
	if is_instance_valid(self):
		#print(clown_data)
		clown_name = clown_data.clown_name
		sprite_atlas = clown_data.sprite_atlas
		sprite.frame = sprite_atlas
		honk.stream = clown_data.honk

func _physics_process(delta : float) -> void:
	if is_active:
		if not is_on_floor():
			velocity.y -= gravity * delta
		move_and_slide()

func _on_pickup_area_body_entered(body : Node3D) -> void:
	if body.is_in_group("player"):
		is_active = false
		collision_shape.set_deferred("disabled", true)
		shadow.visible = false
		var tween = get_tree().create_tween()
		tween.parallel().tween_property(sprite, "global_position", body.global_position, .1).set_trans(Tween.TRANS_ELASTIC)
		tween.parallel().tween_property(sprite, "scale", Vector3.ZERO, .1).set_trans(Tween.TRANS_CUBIC)
		await tween.finished
		ui.add_clown(clown_data)
		ui.timer.add_time(2)
		honk.play()
		await honk.finished
		call_deferred("queue_free")

func _on_pickup_timer_timeout() -> void:
	pickup_area.monitoring = true
