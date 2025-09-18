extends Resource
class_name ClownData

@export var clown_name : String
@export var perk_description : String
@export var sprite_atlas : int
@export var honk : AudioStream
@export var perk_name : String

func _init(_clown_name : String, _perk_description : String, _sprite_atlas : int, _honk : AudioStream, _perk_name : String) -> void:
	clown_name = _clown_name
	perk_description = _perk_description
	sprite_atlas = _sprite_atlas
	honk = _honk
	perk_name = _perk_name

func copy() -> ClownData:
	return ClownData.new(clown_name, perk_description, sprite_atlas, honk, perk_name)
