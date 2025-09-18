#this ui element is used to fade in and out of every scene

extends ColorRect

func _ready() -> void:
	visible = true

func fade_in(time : float = 1.0) -> void:
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(self, "modulate", Color(1,1,1,0), time)
	await tween.finished
	#print("fade finished")

func fade_out(time : float = 1.0) -> void:
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(self, "modulate", Color(1,1,1,1), time)
	await tween.finished
	#print("fade finished")
