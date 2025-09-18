extends HBoxContainer

@onready var time_added_label : RichTextLabel = %TimeAddedLabel

#time variables
var time : float = 60.0
var total_time : float = 0.0

func _process(delta : float) -> void:
	if time >= 0:
		time -= delta
		total_time += delta
		
		var ms = fmod(time,1) * 1000
		var seconds = fmod(time,60)
		var minutes = fmod(time, 3600) / 60
		var str_elapsed = "%02d:%02d:%03d" % [minutes, seconds, ms]
		
		#the timer is composed of one distinct labels for each digit to compensate for the non-monospaced font
		var i = 0
		for digit in str_elapsed:
			if get_children().size() > i:
				get_children()[i].text = "[center]" + digit + "[/center]"
			i += 1

func add_time(seconds_added : float) -> void:
	time += seconds_added
	time_added_label.visible = true
	time_added_label.modulate = Color(1,1,1,1)
	time_added_label.scale = Vector2.ZERO
	
	var seconds = fmod(seconds_added,60)
	var minutes = fmod(seconds_added, 3600) / 60
	var str_time_added = "%02d:%02d" % [minutes, seconds]
	
	time_added_label.text = "[center]+"  + str_time_added + "[/center]"
	
	var tween = get_tree().create_tween()
	tween.tween_property(time_added_label, "scale", Vector2.ONE, .2).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(time_added_label, "modulate", Color(1,1,1,0), 2)
	await tween.finished
