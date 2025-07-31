class_name UI
extends CanvasLayer

#time variables
var time = 1000
var time_offset
var last_tick

var clownt = 0

func _ready():
	time_offset = Time.get_ticks_msec()
	last_tick = Time.get_ticks_msec()


func _process(delta):
	if time >= 0:
		time -= delta * 10
		var seconds = fmod(time,60)
		var minutes = fmod(time, 3600) / 60
		var str_elapsed = "%02d : %02d" % [minutes, seconds]
		
		#var elapsed_ms = Time.get_ticks_msec() - last_tick
		#time -= (elapsed_ms - time_offset)
		#var ms = fmod(time, 1000)
		#var seconds = floor(fmod(time / 1000, 60))
		#var minutes = fmod(time / 60, 60)
		#var str_elapsed = "%02d : %02d : %02d" % [minutes, seconds, ms]
		
		%TimerLabel.text = str_elapsed
		
		var last_tick = Time.get_ticks_msec()
	else:
		display_game_over()

func increase_clownter():
	clownt += 1
	%ClownterLabel.text = str(clownt)

func display_game_over():
	%GameOverMenu.visible = true
	get_tree().paused = true
