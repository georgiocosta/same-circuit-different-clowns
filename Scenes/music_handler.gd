extends Node

var songs

# Called when the node enters the scene tree for the first time.
func _ready():
	songs = get_children()
	songs.shuffle()
	for song in songs:
		song.finished.connect(play_next_song)

func play_next_song():
	var song = songs[0]
	songs.remove_at(0)
	songs.push_back(song)
	songs[0].play()

func stop():
	songs[0].stop()

func pause(is_paused):
	if is_paused:
		songs[0].volume_db = 0
	else:
		songs[0].volume_db = -10
