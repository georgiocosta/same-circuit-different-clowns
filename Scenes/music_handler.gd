#the music handler loops through the music tracks in its list of childreb
#it is also referenced by other nodes that need to stop or change the volume of the game's music

class_name MusicHandler
extends Node

var songs : Array[Node]

func _ready() -> void:
	songs = get_children() as Array[Node]
	songs.shuffle()
	for song in songs:
		song.finished.connect(play_next_song)

func play_next_song() -> void:
	var song = songs[0]
	songs.remove_at(0)
	songs.push_back(song)
	songs[0].play()

func stop() -> void:
	songs[0].stop()

func pause(is_paused : bool) -> void:
	if is_paused:
		songs[0].volume_db = 0
	else:
		songs[0].volume_db = -10
