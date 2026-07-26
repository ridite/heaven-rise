extends Node2D

@onready var player := $Player
@onready var camera := $Camera2D
@onready var world := $World

var current_screen = null

func _physics_process(_delta):
	var player_pos = player.global_position

	for screen in world.get_children():
		var rect = Rect2(screen.global_position, Vector2(640, 360))
		if rect.has_point(player_pos):
			if screen != current_screen:
				current_screen = screen
				screen.apply_camera_limits(camera)
			break
