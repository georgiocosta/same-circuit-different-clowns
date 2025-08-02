extends Node

var clowns = [
	ClownData.new("bubbus", "+30 seconds every lap", 0, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "lap_time_bonus"),
	ClownData.new("paddy", "+1 extra jump", 1, load("res://Audio/SFX/Honks/468443__breviceps__squeaky-toy-1.wav"), "extra_jump"),
	ClownData.new("slippy", "halves friction", 2, load("res://Audio/SFX/Honks/IMBALD.mp3"), "friction_down"),
	ClownData.new("dylan", "does nothing", 3, load("res://Audio/SFX/Honks/dylan_honk.mp3"), "nothing"),
	ClownData.new("popsy", "speed up", 4, load("res://Audio/SFX/Honks/popsy_honk.mp3"), "speed_up"),
	ClownData.new("domino", "not implemented yet", 5, load("res://Audio/SFX/Honks/silence.mp3"), "nothing"),
	ClownData.new("???", "not implemented yet", 6, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("???", "the horse is here.", 7, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("metal bubbus", "double weight", 8, load("res://Audio/SFX/Honks/metal_honk.mp3"), "double_weight"),
	ClownData.new("jingle", "not implemented yet", 10, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("jangle", "not implemented yet", 11, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("tinkle", "not implemented yet", 12, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("rattle", "not implemented yet", 13, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("ding-dong", "not implemented yet", 14, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("subbub", "not implemented yet", 17, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("oopi", "not implemented yet", 20, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "nothing"),
	ClownData.new("dreihander", "anyone remember them?", 98, load("res://Audio/SFX/Honks/dreihander.mp3"), "nothing")
]
