extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var sprite_2d: Sprite2D = $AnimatedSprite2D/Sprite2D
signal intro_finished
var float_tween: Tween
var home_position: Vector2

@export var move_time := Vector2(3.0, 6.0)

var move_tween: Tween

var base_position: Vector2

func _ready():
	animated_sprite_2d.play("default")
	sprite_2d.modulate.a = 0
	start_floating()
	play_intro()
	
			
func start_floating() -> void:
	if float_tween and float_tween.is_valid():
		return

	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)

	float_tween.tween_property(animated_sprite_2d, "position:y", -3.0, 1.0)
	float_tween.tween_property(animated_sprite_2d, "position:y", 0.0, 1.0)

func play_intro():
	_rise()
	await get_tree().create_timer(2).timeout


func _rise():
	var t := create_tween()

	t.parallel().tween_property(sprite_2d, "modulate:a", 1.0, 1.2)
	t.parallel().tween_property(self, "global_position:y", -200.0, 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)

	await t.finished

	intro_finished.emit()
