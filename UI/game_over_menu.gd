extends Control

@onready var game_over_label : RichTextLabel = %GameOverLabel
@onready var center_container : Control = %CenterContainer
@onready var line_edit : LineEdit = %LineEdit
@onready var music : AudioStreamPlayer = %Music
@onready var records : VBoxContainer = %Records

var record_times : Array[Array] = []

var record_index : int = -1

func _on_visibility_changed() -> void:
	if visible == true:
		music.play()
		
		modulate = Color(1,1,1,0)
		center_container.position = Vector2(0, 1000)
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.parallel().tween_property(self, "modulate", Color(1,1,1,1), .5).set_trans(Tween.TRANS_CUBIC)
		tween.parallel().tween_property(center_container, "position", Vector2.ZERO, .5).set_trans(Tween.TRANS_CUBIC)
		
		var i = 0
		
		#print(record_times)
		
		for record in record_times:
			#print(record)
			var total_time = record[0]
			var ms = fmod(total_time,1) * 1000
			var seconds = fmod(total_time,60)
			var minutes = fmod(total_time, 3600) / 60
			var str_elapsed = "%02d:%02d:%03d" % [minutes, seconds, ms]
			
			if record[1] == "you." :
				record[1] = ""
				record_index = i
				line_edit.visible = true
				#print("pos: " + str(records.get_children()[i].global_position))
				#4 is the default BoxContainer separation
				line_edit.global_position.y = records.get_children()[i].global_position.y + i * (records.get_children()[i].custom_minimum_size.y + 4)
			records.get_children()[i].text = "[center]" + str(i + 1) + ". " + str_elapsed + " - " + record[1] + "[/center]"
			i += 1
			
		line_edit.grab_focus()

func _on_restart_button_button_up() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_line_edit_focus_exited() -> void:
	line_edit.grab_focus()

func _on_line_edit_text_submitted(new_text : String) -> void:
	if record_index != -1:
		record_times[record_index][1] = new_text
		line_edit.visible = false
		records.get_children()[record_index].text += new_text
