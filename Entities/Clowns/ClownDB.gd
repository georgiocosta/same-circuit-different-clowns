extends Node

var clowns : Array[ClownData] = [
	ClownData.new("bubbus", "+5 seconds every lap", 0, load("res://Audio/SFX/Honks/27882__stickinthemud__bike-horn-double-toot-01.mp3"), "lap_time_bonus"),
	ClownData.new("paddy", "+1 extra jump", 1, load("res://Audio/SFX/Honks/468443__breviceps__squeaky-toy-1.wav"), "extra_jump"),
	ClownData.new("slippy", "halves friction", 2, load("res://Audio/SFX/Honks/IMBALD.mp3"), "friction_down"),
	ClownData.new("dylan", "does nothing", 3, load("res://Audio/SFX/Honks/dylan_honk.mp3"), "nothing"),
	ClownData.new("popsy", "speed up", 4, load("res://Audio/SFX/Honks/popsy_honk.mp3"), "speed_up"),
	ClownData.new("domino", "silence", 5, load("res://Audio/SFX/Honks/silence.mp3"), "mute"),
	ClownData.new("pogo", "can't stop jumping", 6, load("res://Audio/SFX/537060__suzenako__boing-01.mp3"), "keep_jumping"),
	ClownData.new("whistle", "the horse is here.", 7, load("res://Audio/SFX/Honks/horse.mp3"), "horse"),
	ClownData.new("metal bubbus", "double weight", 8, load("res://Audio/SFX/Honks/metal_honk.mp3"), "double_weight"),
	ClownData.new("luigi", "speed down...", 9, load("res://Audio/SFX/Honks/laugh1.mp3"), "speed_down"),
	ClownData.new("jingle", "faster steering", 10, load("res://Audio/SFX/Honks/tambourine1.mp3"), "steer_speed_up"),
	ClownData.new("jangle", "one less jump", 11, load("res://Audio/SFX/Honks/tambourine2.mp3"), "less_jump"),
	ClownData.new("tinkle", "slower steering", 12, load("res://Audio/SFX/Honks/tambourine3.mp3"), "steer_speed_down"),
	ClownData.new("rattle", "???", 13, load("res://Audio/SFX/Honks/tambourine4.mp3"), "nothing"),
	ClownData.new("ding-dong", "???", 14, load("res://Audio/SFX/Honks/275571__kwahmah_02__doorbell-e.mp3"), "nothing"),
	ClownData.new("chuckles", "drive in reverse", 15, load("res://Audio/SFX/Honks/laugh3.mp3"), "flip_driving"),
	ClownData.new("subbub", "???", 17, load("res://Audio/SFX/Honks/subbub.mp3"), "nothing"),
	ClownData.new("oopi", "???", 20, load("res://Audio/SFX/Honks/oopi.mp3"), "nothing"),
	ClownData.new("nozzle", "weight down", 21, load("res://Audio/SFX/Honks/nozzle.mp3"), "weight_down"),
	ClownData.new("buttons", "reverse steering", 22, load("res://Audio/SFX/Honks/button.mp3"), "flip_steering"),
	ClownData.new("dreihander", "anyone remember them?", 98, load("res://Audio/SFX/Honks/dreihander.mp3"), "nothing")
]
