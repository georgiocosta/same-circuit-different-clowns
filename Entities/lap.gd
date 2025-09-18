extends Node3D

@export var clown_spawns : Array[Node3D]
@onready var clowns : Node3D = $Clowns
@onready var sprite: Sprite3D = %Sprite3D
@onready var lap_sound: AudioStreamPlayer3D = %LapSound

var time_extension : int = 30
var time_bonus : int = 0

var is_active : bool : set = _set_active

signal on_cleared

func _ready() -> void:
	Perks.on_perk.connect(_on_perk)

func _on_perk(perk_name: String, do_call : bool) -> void:
	match perk_name:
		"lap_time_bonus":
			if do_call:
				time_bonus += 5
			else:
				time_bonus -= 5

func _set_active(value : bool) -> void:
	is_active = value
	if is_active:
		sprite.modulate = Color(1, .5, 0, 1)
	else:
		sprite.modulate = Color(1, 1, 1, 1)

func _on_area_3d_body_entered(body : Node3D) -> void:
	if body.is_in_group("player") and is_active:
		lap_sound.play()
		on_cleared.emit()
