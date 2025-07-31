extends Resource
class_name ClownData

@export var clown_name : String
@export var perk_description : String
@export var sprite_atlas : int
@export var honk : AudioStream

func _init(_clown_name, _perk_description, _sprite_atlas, _honk):
	clown_name = _clown_name
	perk_description = _perk_description
	sprite_atlas = _sprite_atlas
	honk = _honk

func copy():
	return ClownData.new(clown_name, perk_description, sprite_atlas, honk)
