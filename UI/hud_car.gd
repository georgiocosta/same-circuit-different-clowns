#this is the ui element in which a the player's inventory of clowns can be seen
#see hud_clown for more

extends TextureRect

@onready var animation_player: AnimationPlayer = %HUDCarAnimationPlayer
@onready var clowns : Node2D = %HUDClowns

func _ready() -> void:
	animation_player.play("RESET")

func jump() -> void:
	animation_player.play("jump")
	for clown in clowns.get_children():
		clown.linear_velocity.y -= 1000

func quiet_honk() -> void:
	for clown in clowns.get_children():
		clown.quiet_honk.play()
		clown.pulse_sprite()
