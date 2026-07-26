extends Label

@export var lifetime := 0.6
@export var distance := 24.0

func show_change(amount: int):
	text = "%+d" % amount

	if amount > 0:
		modulate = Color.INDIAN_RED
	elif amount < 0:
		modulate = Color.LIME_GREEN
	else:
		modulate = Color.WHITE

	scale = Vector2.ONE

	var tween := create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		self,
		"position:y",
		position.y - distance,
		lifetime
	)

	tween.tween_property(
		self,
		"modulate:a",
		0.0,
		lifetime
	)

	tween.tween_property(
		self,
		"scale",
		Vector2.ONE * 1.15,
		0.15
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	await tween.finished
	queue_free()
