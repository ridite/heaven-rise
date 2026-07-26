extends AnimatedSprite2D


func update_alpha(new_value: float) -> void:
	modulate.a = new_value

func start_fading() -> void:
	var new_tween = get_tree().create_tween()
	new_tween.tween_method(update_alpha, 0.8, 0.0, 0.25)
