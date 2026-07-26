extends CanvasLayer

@onready var current_label: Label = $Control/CurrentLabel
@onready var control: Control = $Control

const FloatingNumber = preload("res://scenes/floating_number.tscn")

var current_count := 50
var pending_count := 50
var is_animating := false

func _ready()->void:
	GameManager.connect("change_count", _on_change_count)

func _on_change_count(new_count: int) -> void:
	pending_count = new_count

	if !is_animating:
		animate_count()


func animate_count() -> void:
	is_animating = true

	while current_count != pending_count:
		var old_count := current_count
		var new_count := pending_count

		current_count = new_count

		var delta := new_count - old_count

		if delta != 0:
			var popup = FloatingNumber.instantiate()
			control.add_child(popup)

			popup.position = current_label.position + Vector2(0, -10)
			popup.show_change(delta)

		var direction := -1.0 if new_count > old_count else 1.0
		var start_y := current_label.position.y

		var tween := create_tween()
		tween.set_parallel(true)

		tween.tween_property(
			current_label,
			"position:y",
			start_y + 8.0 * direction,
			0.08
		).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

		tween.tween_property(
			current_label,
			"modulate:a",
			0.0,
			0.08
		)

		await tween.finished

		current_label.text = str(new_count)
		current_label.position.y = start_y - 8.0 * direction

		var enter := create_tween()
		enter.set_parallel(true)

		enter.tween_property(
			current_label,
			"position:y",
			start_y,
			0.12
		).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

		enter.tween_property(
			current_label,
			"modulate:a",
			1.0,
			0.08
		)

		await enter.finished

	is_animating = false
