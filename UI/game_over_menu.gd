extends Control

@onready var game_over_label = %GameOverLabel
@onready var center_container = %CenterContainer
@onready var line_edit = %LineEdit

var record_times = []

var record_index = -1

func _on_visibility_changed():
	if visible == true:
		%Music.play()
		
		modulate = Color(1,1,1,0)
		center_container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .5).set_trans(Tween.TRANS_CUBIC)
		tween.parallel().tween_property(center_container, "position", Vector2.ZERO, .5).set_trans(Tween.TRANS_CUBIC)
		
		var i = 0
		
		print(record_times)
		
		for record in record_times:
			print(record)
			var total_time = record[0]
			var ms = fmod(total_time,1) * 1000
			var seconds = fmod(total_time,60)
			var minutes = fmod(total_time, 3600) / 60
			var str_elapsed = "%02d:%02d:%03d" % [minutes, seconds, ms]
			
			if record[1] == "you." :
				record[1] = ""
				record_index = i
				line_edit.visible = true
				print("pos: " + str(%Records.get_children()[i].global_position))
				#4 is the default BoxContainer separation
				%LineEdit.global_position.y = %Records.get_children()[i].global_position.y + i * (%Records.get_children()[i].custom_minimum_size.y + 4)
				#%LineEdit.set_deferred("global_position", %Records.get_children()[i].global_position + %Records.get_children()[i].size / 2)
			
			%Records.get_children()[i].text = "[center]" + str(i + 1) + ". " + str_elapsed + " - " + record[1] + "[/center]"
			i += 1
			
		line_edit.grab_focus()

func _on_restart_button_button_up():
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_line_edit_focus_exited():
	line_edit.grab_focus()


func _on_line_edit_text_submitted(new_text):
	if record_index != -1:
		record_times[record_index][1] = new_text
		line_edit.visible = false
		%Records.get_children()[record_index].text += new_text
