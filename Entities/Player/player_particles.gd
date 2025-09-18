extends Node3D

@export var player : RigidBody3D

@onready var dust_particles: CPUParticles3D = %DustParticles
@onready var land_particles: CPUParticles3D = %LandParticles

func _ready():
	player.on_land.connect(emit.bind(true, land_particles))
	player.on_drift.connect(emit.bind(dust_particles))

func emit(is_emitting, particles):
	#print(particles.name + " " + str(is_emitting))
	particles.emitting = is_emitting
