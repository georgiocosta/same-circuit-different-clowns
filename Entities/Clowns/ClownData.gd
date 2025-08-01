extends Resource
class_name ClownData

@export var clown_name : String
@export var perk_description : String
@export var sprite_atlas : int
@export var honk : AudioStream
@export var perk_name : String

func _init(_clown_name, _perk_description, _sprite_atlas, _honk, _perk_name):
	clown_name = _clown_name
	perk_description = _perk_description
	sprite_atlas = _sprite_atlas
	honk = _honk
	perk_name = _perk_name

func copy():
	return ClownData.new(clown_name, perk_description, sprite_atlas, honk, perk_name)
