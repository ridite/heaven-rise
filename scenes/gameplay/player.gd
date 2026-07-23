extends CharacterBody2D

class_name Player

@onready var sprite: AnimatedSprite2D = $GhostSprite


@export var DASH_SPEED: float = 300.0

var is_dashing: bool = false
var dash_target: Vector2 = Vector2.ZERO

var float_tween: Tween

func _ready() -> void:
	start_floating()
	sprite.play("idle")

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dash"):
		dash_target = get_global_mouse_position()
		is_dashing = true
		if float_tween and float_tween.is_valid():
			float_tween.pause()
		sprite.play("dash")

func _physics_process(delta: float) -> void:
	if is_dashing:
		var distance_to_target: float = global_position.distance_to(dash_target)
		var step: float = DASH_SPEED * delta
		
		if distance_to_target <= step:
			global_position = dash_target
			velocity = Vector2.ZERO
			is_dashing = false
			start_floating()
			sprite.play("idle")
		else:
			var direction: Vector2 = global_position.direction_to(dash_target)
			velocity = direction * DASH_SPEED
			move_and_slide()
			
			if get_slide_collision_count() > 0:
				is_dashing = false
				sprite.play("idle")
	
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0

func start_floating():
	if float_tween and float_tween.is_valid():
		float_tween.play()
		return
	
	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)
	
	float_tween.tween_property(sprite, "position:y", -3.0, 1.0)
	float_tween.tween_property(sprite, "position:y", 0.0, 1.0)
	
