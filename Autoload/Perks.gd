#this autoload script handles clown perks
#the on_perk signal has a parameter for the perk's name and do_call, which specifies whether the perk is being added or removed
#most perks are processed in player_perks.gd, though there are a few exceptions

extends Node

signal on_perk

func call_perk(perk : String, do_call : bool) -> void:
	on_perk.emit(perk, do_call)
