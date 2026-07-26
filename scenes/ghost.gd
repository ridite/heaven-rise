extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $"../Timer"

var float_tween: Tween
var home_position: Vector2

@export var move_time := Vector2(3.0, 6.0)

var move_tween: Tween

var scare_tween: Tween
var shake_tween: Tween

@export var scare_duration := 1.0
@export var max_shake := 4.0
@export var max_rotation := 5.0

var base_position: Vector2
var scared := false
var scare_time := 0.0

func _ready():
	timer.timeout.connect(become_scared)
	animated_sprite_2d.play("default")
	change_direction()

func _process(delta):
	if !scared: return

	scare_time -= delta

	var t := scare_time / scare_duration
	var strength = max_shake * max(t, 0.0)
	var rotation = max_rotation * max(t, 0.0)

	animated_sprite_2d.position = base_position + Vector2(randf_range(-strength, strength), randf_range(-strength, strength))
	animated_sprite_2d.rotation_degrees = randf_range(-rotation, rotation)

	if scare_time <= 0.0:
		scared = false
		animated_sprite_2d.position = base_position
		animated_sprite_2d.rotation_degrees = 0
		start_floating()
		animated_sprite_2d.play("default")
		await get_tree().create_timer(1.5).timeout
		change_direction()
		
func start_floating() -> void:
	if float_tween and float_tween.is_valid():
		return

	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)

	float_tween.tween_property(animated_sprite_2d, "position:y", -3.0, 1.0)
	float_tween.tween_property(animated_sprite_2d, "position:y", 0.0, 1.0)

func change_direction():
	if move_tween and move_tween.is_valid():
		move_tween.kill()

	var screen_size = get_viewport_rect().size

	var target = Vector2(
		randf_range(0, screen_size.x),
		randf_range(0, screen_size.y)
	)
	
	animated_sprite_2d.flip_h = target.x < position.x

	move_tween = create_tween()
	move_tween.set_trans(Tween.TRANS_SINE)
	move_tween.set_ease(Tween.EASE_IN_OUT)
	move_tween.tween_property(self, "global_position", target, randf_range(move_time.x, move_time.y))

	move_tween.finished.connect(change_direction)

func become_scared():
	animated_sprite_2d.play("scared")

	if scare_tween: scare_tween.kill()
	if move_tween: move_tween.kill()
	if float_tween: float_tween.kill()

	base_position = animated_sprite_2d.position

	scared = true
	scare_time = scare_duration

	scare_tween = create_tween()

	scare_tween.tween_property(animated_sprite_2d, "scale", Vector2(1.3, 0.7), 0.06)
	scare_tween.tween_property(animated_sprite_2d, "scale", Vector2(0.9, 1.1), 0.08)
	scare_tween.tween_property(animated_sprite_2d, "scale", Vector2.ONE, 0.14)

func _shake(duration: float):
	shake_tween = create_tween()

	var elapsed := 0.0
	var step := 0.02

	while elapsed < duration:
		var t := elapsed / duration
		var strength = lerp(max_shake, 0.0, t)
		var rotation = lerp(max_rotation, 0.0, t)

		shake_tween.tween_callback(func():
			animated_sprite_2d.position = base_position + Vector2(
				randf_range(-strength, strength),
				randf_range(-strength, strength)
			)

			animated_sprite_2d.rotation_degrees = randf_range(-rotation, rotation)
		)

		shake_tween.tween_interval(step)

		elapsed += step

	shake_tween.tween_callback(func():
		animated_sprite_2d.position = base_position
		animated_sprite_2d.rotation = 0
	)
