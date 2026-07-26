extends TextureButton

var paused: bool = false


func _on_pressed() -> void:
	paused = not paused
	if paused:
		GameManager.pause()
	else:
		GameManager.resume()
