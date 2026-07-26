extends Node2D

func apply_camera_limits(camera: Camera2D):
	camera.limit_left = int(global_position.x)
	camera.limit_top = int(global_position.y)
	camera.limit_right = int(global_position.x + 640)
	camera.limit_bottom = int(global_position.y + 360)
