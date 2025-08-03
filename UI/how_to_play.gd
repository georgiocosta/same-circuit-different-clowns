extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	%AnimationPlayer.play("disposal")
	var tween = get_tree().create_tween()
	tween.tween_property(%FadeIn, "modulate", Color(1,1,1,0), 1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_button_up():
	get_tree().change_scene_to_file("res://UI/title_screen.tscn")
