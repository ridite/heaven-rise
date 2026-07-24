extends CanvasLayer
@onready var current_label: Label = $Control/CurrentLabel
@onready var control: Control = $Control


var current_count: int = 50
var is_animating:bool = false
	
func _on_game_manager_change_count(new_count: int) -> void:
	animate_count(new_count)

func animate_count(new_count: int) -> void:
	var old_count := current_count
	current_count = new_count

	var direction := -1.0 if new_count > old_count else 1.0
	var start_y := current_label.position.y

	var tween := create_tween()

	# Old number: quickly move out + fade
	tween.set_parallel(true)
	tween.tween_property(
		current_label, "position:y",
		start_y + 8.0 * direction, 0.08
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	tween.tween_property(
		current_label, "modulate:a",
		0.0, 0.08
	)

	await tween.finished

	# Change while invisible
	current_label.text = str(new_count)
	current_label.position.y = start_y - 8.0 * direction

	# New number: enter + slightly overshoot
	var enter := create_tween()
	enter.set_parallel(true)

	enter.tween_property(
		current_label, "position:y",
		start_y, 0.12
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	enter.tween_property(
		current_label, "modulate:a",
		1.0, 0.08
	)
	
