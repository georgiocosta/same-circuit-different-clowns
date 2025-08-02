extends CharacterBody3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var sprite = $Sprite3D
@onready var honk = %Honk
@onready var pickup_area = %PickupArea

#clown properties
@export var clown_name : String
@export var perk_description : String

var is_active = true

var sprite_atlas

var clown_data : set = setup

func _ready():
	clown_data = ClownDB.clowns[0]
	#sprite_atlas = sprite.frame

func setup(_clown_data):
	clown_data = _clown_data
	if is_instance_valid(self):
		print(clown_data)
		clown_name = clown_data.clown_name
		perk_description = clown_data.perk_description
		sprite_atlas = clown_data.sprite_atlas
		sprite.frame = sprite_atlas
		honk.stream = clown_data.honk

func _physics_process(delta):
	if is_active:
		# Add the gravity.
		if not is_on_floor():
			velocity.y -= gravity * delta

		move_and_slide()

func _on_pickup_area_body_entered(body):
	if body.is_in_group("player"):
		if body.is_grounded:
			is_active = false
			%CollisionShape3D.set_deferred("disabled", true)
			%Shadow.visible = false
			var tween = get_tree().create_tween()
			tween.parallel().tween_property(sprite, "global_position", body.global_position, .1).set_trans(Tween.TRANS_ELASTIC)
			tween.parallel().tween_property(sprite, "scale", Vector3.ZERO, .1).set_trans(Tween.TRANS_CUBIC)
			await tween.finished
			var ui = get_tree().get_first_node_in_group("ui")
			ui.add_clown(clown_data)
			ui.time += 10
			honk.play()
			await honk.finished
			call_deferred("queue_free")

func _on_pickup_timer_timeout():
	pickup_area.monitoring = true
