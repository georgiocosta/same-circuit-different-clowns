extends Node

var clowns = [
	ClownData.new("Bubbus", "+30 seconds every lap", 0, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "lap_time_bonus"),
	ClownData.new("Paddy", "+1 extra jump", 1, load("res://Audio/SFX/Honks/468443__breviceps__squeaky-toy-1.wav"), "extra_jump"),
	ClownData.new("Slippy", "halves friction", 2, load("res://Audio/SFX/Honks/IMBALD.mp3"), "friction_down"),
	ClownData.new("Dylan", "does nothing", 3, load("res://Audio/SFX/Honks/dylan_honk.mp3"), "nothing"),
	ClownData.new("Popsy", "speed up", 4, load("res://Audio/SFX/Honks/popsy_honk.mp3"), "speed_up"),
	ClownData.new("Domino", "not implemented yet", 5, load("res://Audio/SFX/Honks/silence.mp3"), "nothing"),
	ClownData.new("Metal Bubbus", "not implemented yet", 8, load("res://Audio/SFX/Honks/metal_honk.mp3"), "nothing")
]
