extends CanvasLayer

var time = 100

var clownt = 0

func _ready():
	pass # Replace with function body.


func _process(delta):
	if time >= 0:
		time -= delta * 10
		var seconds = fmod(time,60)
		var minutes = fmod(time, 3600) / 60
		var str_elapsed = "%02d : %02d" % [minutes, seconds]
		%TimerLabel.text = str_elapsed

func increase_clownter():
	clownt += 1
	%ClownterLabel.text = str(clownt)
